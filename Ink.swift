import UIKit

// 画布坐标为 600 点。整篇每格 100 点，速度阈值按格宽归一化。
struct InkProfile: Codable {
    var note:GoodnotesPenConfig? = nil
    var smooth:CGFloat = 0.010   // 慢速 EMA 时间常数（秒），增大更稳、延迟更高
    var speed:CGFloat = 0.36     // 增大后疾笔更细
    var force:CGFloat = 0.58     // 提按对比，0 只依赖速度
    var tail:CGFloat = 1.45      // 飞锋外推长度，以笔径为单位
    var corner:CGFloat = 0.32    // 转折外侧加墨强度
    var angle:CGFloat = -38      // 无压感设备笔尖角度（度），绝对值越小竖画越厚
    var aspect:CGFloat = 0.60    // 笔尖短轴/长轴
    var scale:CGFloat = 0.68     // 与界面粗细的比例
    var tooth:CGFloat = 0.016    // 轮廓纤维噪声
    var graphite = false
    var entry:CGFloat = 0.38     // 起笔半径比例
    var widthTau:CGFloat = 0.012 // 宽度低通时间常数
    static let fountain = InkProfile()
    static let brush = InkProfile(smooth:0.012,speed:0.55,force:0.87,tail:2.1,corner:0.58,angle:-33,aspect:0.51,scale:1.52,tooth:0.024,entry:0.20)
    static let soft = InkProfile(speed:0.49,force:0.81,tail:1.95,corner:0.48,angle:-36,aspect:0.64,scale:1.06,tooth:0.022,entry:0.25)
    static let pencil = InkProfile(speed:0.23,force:0.46,tail:0.8,corner:0.10,aspect:0.78,scale:0.67,tooth:0.078,graphite:true,entry:0.60)
    static let gel = InkProfile(speed:0.14,force:0.21,tail:0.65,corner:0.12,aspect:0.86,scale:0.82,entry:0.78)
    static let rubber = InkProfile(speed:0,force:0,tail:0,corner:0,aspect:1,scale:1,tooth:0,entry:1)
    static func preset(_ pen:Int)->InkProfile {
        switch pen { case 0:return brush; case 1:return InkProfile(note:.fineBallpoint,aspect:1); case 6:return InkProfile(note:.softMarker,aspect:1); case 2:return pencil; case 3:return rubber; case 5:return soft; default:return InkProfile(note:.goodnotesFountain,angle:-28,aspect:0.64) }
    }
}
private extension CGPoint {
    static func + (a:Self,b:Self)->Self { .init(x:a.x+b.x,y:a.y+b.y) }
    static func - (a:Self,b:Self)->Self { .init(x:a.x-b.x,y:a.y-b.y) }
    static func * (a:Self,k:CGFloat)->Self { .init(x:a.x*k,y:a.y*k) }
    var length:CGFloat { hypot(x,y) }
    var unit:Self { self*(1/max(0.00001,length)) }
    var normal:Self { .init(x:-y,y:x) }
    func dot(_ b:Self)->CGFloat { x*b.x+y*b.y }
    func cross(_ b:Self)->CGFloat { x*b.y-y*b.x }
}
private func clamp01(_ x:CGFloat)->CGFloat { min(1,max(0,x)) }
struct InkDynamics {
    private var note = NoteFilter()
    private var raw = CGPoint.zero
    private var time:Double = 0
    private var filtered = CGPoint.zero
    private var velocity:CGFloat = 0
    private var previousSpeed:CGFloat = 0
    private var pressure:CGFloat = 0.46
    private var width:CGFloat = 0
    private var direction:CGFloat = 0
    private var lastMotion:Double = 0
    private var travelled:CGFloat = 0
    private var samples = 0
    private var finalTime:Double = 0
    private var unit:CGFloat = 1
    private var diameter:CGFloat = 1
    mutating func feed(_ m:inout Mark, point p:CGPoint, time stamp:Double, pressure force:CGFloat?,
                       tilt:CGFloat, azimuth:CGFloat, roll:CGFloat, size:CGFloat, small:Bool, up:Bool) {
        guard let cfg = m.profile, p.x.isFinite,p.y.isFinite,stamp.isFinite else { return }
        if let config = cfg.note {
            note.add(&m,config,p,stamp,force,size,small,up)
            return
        }
        let first = samples == 0
        let dt = first ? 0.008 : max(0.002,min(0.08,stamp-time))
        let delta = (p-raw).length
        finalTime = stamp
        if first {
            unit = small ? 1.0/6 : 1
            diameter = m.erase ? max(26*unit,2*size) : size*cfg.scale
            direction = cfg.angle * .pi/180
            lastMotion = stamp
        } else if delta < 0.16*unit { return }
        previousSpeed = velocity
        let v = first ? 0 : min(3,delta/(dt*unit*1450))
        velocity += (v-velocity)*(1-exp(-dt/0.014))
        if delta > 0.6*unit { lastMotion = stamp }
        let fast = clamp01(velocity)
        let alpha = 1-exp(-dt/(max(0.0002,cfg.smooth)/(1+fast*4)))
        filtered = first || up ? p : filtered+(p-filtered)*alpha
        if let last = m.points.last { travelled += (filtered-last).length }
        let f = force.flatMap { $0.isFinite && $0 > 0 ? clamp01($0) : nil } ?? (up ? pressure : 0.50-0.18*fast)
        pressure += (f-pressure)*(first ? 1 : 1-exp(-dt/0.012))
        let slope = tilt.isFinite ? clamp01(tilt) : 0.35
        let a = cfg.angle * .pi/180 + (azimuth.isFinite ? sin(azimuth)*slope*0.22 : 0) + (roll.isFinite ? roll : 0)
        let da = atan2(sin(a-direction),cos(a-direction))
        direction += da*(first ? 1 : 1-exp(-dt/0.018))
        let load = 1-cfg.force+cfg.force*pow(pressure,0.72)*1.45
        let target = diameter*load*(1-fast*cfg.speed)*(1+0.36*cfg.force*slope)
        width += (target-width)*(first ? 1 : 1-exp(-dt/cfg.widthTau))
        let t = clamp01(max(CGFloat(samples)/4,travelled/max(1,diameter*1.2)))
        let attack = cfg.entry+(1-cfg.entry)*t*t*(3-2*t)
        m.points.append(filtered)
        m.sizes.append(max(small ? 0.28 : 0.5,width*attack))
        m.angles?.append(direction + (1-t)*0.26)
        m.speeds?.append(fast)
        raw = p
        time = stamp
        samples += 1
    }
    mutating func lift(_ m:inout Mark, snapped:Bool) {
        guard let cfg = m.profile, !m.erase, !snapped, let p = m.points.last else { return }
        if let config = cfg.note { note.finish(&m,config); return }
        let n = m.points.count
        if n == 1 || travelled < 0.20*diameter {
            m.sizes[0] = max(width*0.83,m.sizes[0])
            return
        }
        guard cfg.tail > 0 else { return }
        let q = m.points[n-2]
        let u = (p-q).unit
        let before = n > 2 ? (q-m.points[n-3]).unit : u
        let bend = max(-0.6,min(0.6,before.cross(u)))
        let decel = max(0,previousSpeed-velocity)
        let pause = max(0,finalTime-lastMotion)
        let energy = clamp01((velocity-0.09-decel*0.7)*1.55)*exp(-pause/0.042)
        let fast = energy > 0.11
        let endWidth = m.sizes[n-1]
        let reach = min(travelled*0.34,diameter*cfg.tail*energy,32*unit)
        if fast {
            var d:CGFloat = 0
            for i in stride(from:n-1,through:1,by:-1) {
                let k = max(0,1-d/max(0.1,reach))
                if k == 0 { break }
                m.sizes[i] *= 1-0.35*k*energy
                d += (m.points[i]-m.points[i-1]).length
            }
        }
        let root = m.sizes[n-1]
        for i in 1...5 {
            let t = CGFloat(i)/5
            let offset:CGPoint
            let w:CGFloat
            if fast {
                offset = (u*t+u.normal*(bend*0.58*t*t))*reach
                w = root*pow(1-t,1.12)
            } else {
                offset = (u*(0.22*t)+u.normal*(0.032*t*t))*endWidth
                w = root*(1+0.08*sin(t * .pi)-0.05*t*t)
            }
            m.points.append(p+offset)
            m.sizes.append(max(0.015,w))
            m.angles?.append(direction+bend*t*0.3)
            m.speeds?.append(energy)
        }
    }
}

// 每个画布独享缓存，落笔复用数组；仅更新末段。预览和最终重绘使用相同的采样规则。
final class InkOutline {
    private let note = NoteEnvelope()
    private var left:[CGPoint] = []
    private var right:[CGPoint] = []
    private var starts:[Int] = []
    private var corners:[(Int,[CGPoint])] = []
    func reset() {
        note.reset()
        left.removeAll(keepingCapacity:true)
        right.removeAll(keepingCapacity:true)
        starts.removeAll(keepingCapacity:true)
        corners.removeAll(keepingCapacity:true)
    }
    private static func noise(_ index:Int)->CGFloat {
        var x = UInt32(truncatingIfNeeded:index) &* 0x9e3779b9
        x ^= x >> 16
        x &*= 0x85ebca6b
        return CGFloat(x & 65535)/32768-1
    }
    private static let grain:CGImage = {
        let pixels = (0..<1048576).map { UInt8(164+90*noise($0)) }
        let provider = CGDataProvider(data:Data(pixels) as CFData)!
        return CGImage(width:1024,height:1024,bitsPerComponent:8,bitsPerPixel:8,bytesPerRow:1024,space:CGColorSpaceCreateDeviceGray(),bitmapInfo:[],provider:provider,decode:nil,shouldInterpolate:false,intent:.defaultIntent)!
    }()
    func paint(_ m:Mark,_ ctx:CGContext) {
        if m.profile?.note != nil { note.paint(m,ctx); return }
        guard let cfg = m.profile, let angles = m.angles, let speeds = m.speeds,
              m.points.count == angles.count, angles.count == speeds.count, !angles.isEmpty else { return }
        let n = m.points.count
        let path = CGMutablePath()
        if n == 1 {
            let r = m.sizes[0]/2
            var matrix = CGAffineTransform(translationX:m.points[0].x,y:m.points[0].y).rotated(by:angles[0])
            path.addPath(CGPath(ellipseIn:CGRect(x:-r,y:-r*cfg.aspect,width:r*2,height:r*2*cfg.aspect),transform:&matrix))
        } else {
            // 追加点仅改变上一末段的虚拟控制点。
            let start = max(0,starts.count-1)
            if start < starts.count {
                let cut = starts[start]
                left.removeSubrange(cut...)
                right.removeSubrange(cut...)
                starts.removeSubrange(start...)
                while let k = corners.last?.0,k >= start { corners.removeLast() }
            }
            for i in start..<(n-1) {
                starts.append(left.count)
                let b = m.points[i], c = m.points[i+1]
                let a = i == 0 ? b*2-c : m.points[i-1]
                let d = i+2 < n ? m.points[i+2] : c*2-b
                // 均匀三次 B 样条转为相邻 C² 连续的三次 Bézier 段。
                let p0 = (a+b*4+c)*(1.0/6)
                let p1 = (b*2+c)*(1.0/3)
                let p2 = (b+c*2)*(1.0/3)
                let p3 = (b+c*4+d)*(1.0/6)
                let incoming = (b-a).unit, outgoing = (c-b).unit
                let turn = i >= n-6 && (c-b).length < m.sizes[i]*0.12 ? 0 : clamp01((0.80-incoming.dot(outgoing))*1.35)
                let compression = turn*cfg.corner*max(0,1-speeds[i]*1.5)
                if compression > 0.035 && i > 0 {
                    let outer = (incoming-outgoing).unit
                    let r = m.sizes[i]*0.5
                    let tip = b+outer*(r*(0.65+compression))
                    let t = outer.normal*(r*0.55)
                    corners.append((i,[b-outer*(r*0.45),b+t,tip+t*0.5,tip-t*0.61,b-t]))
                }
                let count = max(2,Int(min(96,ceil((c-b).length/1.25))))
                for j in 0..<(count+(i == n-2 ? 1 : 0)) {
                    let t = CGFloat(j)/CGFloat(count),s = 1-t
                    let u = p0*(s*s*s)+p1*(3*s*s*t)
                    let v = p2*(3*s*t*t)+p3*(t*t*t)
                    let p = u+v
                    var tangent = (p1-p0)*(s*s)+(p2-p1)*(2*s*t)+(p3-p2)*(t*t)
                    if tangent.length < 0.0001 { tangent = outgoing.length > 0 ? outgoing : CGPoint(x:1,y:0) }
                    let normal = tangent.unit.normal
                    let angle = angles[i]*s+angles[i+1]*t
                    let axis = CGPoint(x:cos(angle),y:sin(angle))
                    let projection = axis.dot(normal)
                    let k = cfg.aspect*cfg.aspect
                    let support = sqrt(k+(1-k)*projection*projection)
                    let radius = (m.sizes[i]*s+m.sizes[i+1]*t)*0.5
                    // 椭圆沿法向的支撑点，保留笔锋旋转带来的侧向偏移。
                    let offset = (normal*k+axis*((1-k)*projection))*(radius/support)
                    let seed = left.count*2
                    left.append(p+offset*(1+cfg.tooth*Self.noise(seed)))
                    right.append(p-offset*(1+cfg.tooth*Self.noise(seed+1)))
                }
            }
            guard let l = left.last,let r = right.last else { return }
            path.addLines(between:left)
            let end = (m.points[n-1]-m.points[n-2]).unit
            let cap = end*(m.sizes[n-1]*0.55)
            path.addCurve(to:r,control1:l+cap,control2:r+cap)
            for point in right.reversed().dropFirst() { path.addLine(to:point) }
            let cut = (m.points[1]-m.points[0]).unit*(m.sizes[0]*0.25)
            path.addQuadCurve(to:left[0],control:(left[0]+right[0])*0.5-cut)
            path.closeSubpath()
            for (_,poly) in corners { path.addLines(between:poly); path.closeSubpath() }
        }
        if cfg.graphite {
            ctx.interpolationQuality = .none
            let box = path.boundingBoxOfPath
            let origin = CGPoint(x:min(-100,box.minX),y:min(-100,box.minY))
            ctx.clip(to:CGRect(origin:origin,size:CGSize(width:1200,height:1200)),mask:Self.grain)
            ctx.addPath(path)
            ctx.fillPath()
        } else {
            ctx.addPath(path)
            ctx.fillPath(using:.winding)
        }
    }
}

// 日常笔配置。每笔保存配置快照，调参不会改变已保存的字迹。
struct GoodnotesPenConfig: Codable {
    var stabilization:CGFloat = 0.018  // 秒，慢写时位置 EMA 时间常数，大则更稳
    var speedGain:CGFloat = 8         // 快写降低滤波延迟的强度
    var minWidthRatio:CGFloat = 0.65  // 相对于基础直径的下限，含起收笔
    var maxWidthRatio:CGFloat = 1.35  // 上限，避免重压积墨
    var smoothingFactor:CGFloat = 0.31 // 120 Hz 下的宽度跟随率，小则过渡更慢
    var pressureWeight:CGFloat = 0.34 // 压力增益，设为 0 可忽略压感
    var velocityWeight:CGFloat = 0.24 // 快写减细强度
    var cornerWeight:CGFloat = 0.055  // 慢折增厚量
    var taperLength:CGFloat = 1.45    // 收锋区长度，以基础笔径计，0 关闭
    var taperDepth:CGFloat = 0.26     // 快速抬笔最大收细比例
    var entryRatio:CGFloat = 0.78     // 起笔宽度比例
    var entrySteps:Int = 3            // 渐入采样步数，建议 2～4
    var baseScale:CGFloat = 0.54       // 粗细滑杆到基础直径的倍率
    var referenceSpeed:CGFloat = 1250 // 每秒单字画布点数，整篇自动换算
    var speedTau:CGFloat = 0.019      // 速度低通时间常数，秒
    var pressureTau:CGFloat = 0.023   // 压力低通时间常数，秒
    var widthSlew:CGFloat = 0.043     // 每 1/120 秒最大宽度变化比例
    var chisel:Bool? = nil  // nil 保留 1.5 的圆头笔
    static let goodnotesFountain = Self(stabilization:0.015,speedGain:8,minWidthRatio:0.65,maxWidthRatio:1.35,smoothingFactor:0.38,pressureWeight:0.64,velocityWeight:0.34,cornerWeight:0.066,taperLength:2.25,taperDepth:0.96,entryRatio:0.30,baseScale:0.73,referenceSpeed:1150,pressureTau:0.016,widthSlew:0.067,chisel:true)
    static let fineBallpoint = Self(stabilization:0.015,minWidthRatio:0.89,maxWidthRatio:1.11,smoothingFactor:0.23,pressureWeight:0.09,velocityWeight:0.075,cornerWeight:0.018,taperLength:0.85,taperDepth:0.07,entryRatio:0.93,baseScale:0.42)
    static let softMarker = Self(stabilization:0.024,speedGain:7,minWidthRatio:0.79,maxWidthRatio:1.22,smoothingFactor:0.25,pressureWeight:0.22,velocityWeight:0.16,cornerWeight:0.04,taperLength:1.1,taperDepth:0.13,entryRatio:0.88,baseScale:0.82)
}
private func ease(_ t:CGFloat)->CGFloat {
    let x = clamp01(t)
    return x*x*(3-2*x)
}
private struct NoteFilter {
    var lastRaw = CGPoint.zero
    var pos = CGPoint.zero
    var heading = CGPoint.zero
    var lastTime = 0.0
    var releaseSpeed:CGFloat = 0
    var crest:CGFloat = 0.38
    var speed:CGFloat = 0
    var pressure:CGFloat = 0.5
    var stability:CGFloat = 0
    var ratio:CGFloat = 1
    var base:CGFloat = 1
    var length:CGFloat = 0
    var pause:CGFloat = 0
    mutating func add(_ m:inout Mark,_ cfg:GoodnotesPenConfig,_ p:CGPoint,_ time:Double,_ f:CGFloat?,_ size:CGFloat,_ small:Bool,_ up:Bool) {
        let first = m.points.isEmpty
        let unit:CGFloat = small ? 1.0/6 : 1
        let dt = first ? 1.0/120 : min(0.08,max(0.001,time-lastTime))
        if first { base = max(0.38,size*cfg.baseScale); pos = p; lastRaw = p }
        let delta = (p-lastRaw).length
        pause = dt
        if !first && delta < 0.18*unit {
            if up, (pos-p).length > 0.12*unit {
                m.points.append(p)
                m.sizes.append(m.sizes.last ?? base)
            }
            return
        }
        let v = clamp01(delta/(dt*unit*max(1,cfg.referenceSpeed)))
        speed += (v-speed)*(1-exp(-dt/max(0.001,cfg.speedTau)))
        releaseSpeed = max(speed,releaseSpeed*exp(-dt/0.045))
        let gain = 1+cfg.speedGain*max(speed,0.55*v)
        let a = 1-exp(-dt*gain/max(0.0001,cfg.stabilization))
        let old = pos
        pos = up ? p : pos+(p-pos)*a
        let diff = pos-old
        let dist = diff.length
        length += dist
        var turn:CGFloat = 0
        if dist > 0.32*unit {
            let dir = diff.unit
            if heading.length > 0 { turn = clamp01(1-heading.dot(dir)) }
            heading = dir
        }
        let valid = f.flatMap { $0.isFinite && $0 > 0 ? clamp01($0) : nil }
        // Apple Pencil 的轻写区间通常小于总量程的一半，开方后更易区分轻重。
        let mapped = cfg.chisel == true ? valid.map { clamp01(sqrt($0)*1.28) } : valid
        let input = mapped ?? (up ? pressure : 0.5)
        let reliability:CGFloat = valid == nil ? 0 : 1-ease((abs(input-pressure)-0.25)/0.4)
        let lp = 1-exp(-dt/max(0.001,cfg.pressureTau))
        stability += (reliability-stability)*lp
        pressure += (input-pressure)*lp
        crest = max(pressure,crest*exp(-dt/0.12))
        let load = cfg.pressureWeight*stability*(pressure-0.5)
        let slow = cfg.velocityWeight*(0.38-speed)+cfg.cornerWeight*turn*(1-speed)
        let target = max(cfg.minWidthRatio,min(cfg.maxWidthRatio,1+load+slow))
        let blend = 1-pow(1-clamp01(cfg.smoothingFactor),dt*120)
        let limit = cfg.widthSlew*min(2,dt*120)
        ratio += min(limit,max(-limit,(target-ratio)*blend))
        let t = ease(CGFloat(m.points.count)/CGFloat(max(1,cfg.entrySteps)))
        let entry = cfg.chisel == true ? ease(length/max(0.18,base*0.95)) : t
        let width = ratio*(cfg.entryRatio+(1-cfg.entryRatio)*entry)
        m.points.append(pos)
        m.sizes.append(base*min(cfg.maxWidthRatio,max(cfg.chisel == true ? cfg.entryRatio : cfg.minWidthRatio,width)))
        lastTime = time
        lastRaw = p
    }
    mutating func finish(_ m:inout Mark,_ c:GoodnotesPenConfig) {
        if c.chisel == true { releaseNib(&m,c); return }
        guard m.points.count > 1, c.taperLength > 0 else { return }
        let span = min(base*c.taperLength,length*0.34)
        guard span > 0.01 else { return }
        let depth = c.taperDepth*(0.35+0.65*ease(speed*1.6))*exp(-max(0,pause-0.025)*14)
        var distance:CGFloat = 0
        for i in stride(from:m.points.count-1,through:1,by:-1) {
            let step = (m.points[i]-m.points[i-1]).length
            if distance+step > span && step > base*0.5 {
                // 低采样时补一个收锋起点，防止最后一长段整段被削细。
                let t = (span-distance)/step
                let p = m.points[i]+(m.points[i-1]-m.points[i])*t
                let w = m.sizes[i]*(1-t)+m.sizes[i-1]*t
                m.sizes[i] = max(base*c.minWidthRatio,m.sizes[i]*(1-depth*ease(1-distance/span)))
                m.points.insert(p,at:i)
                m.sizes.insert(w,at:i)
                break
            }
            m.sizes[i] = max(base*c.minWidthRatio,m.sizes[i]*(1-depth*ease(1-distance/span)))
            distance += step
            if distance >= span { break }
        }
    }
}

// 同向闭合的变径胶囊共用一次 non-zero 填充，重叠处不会叠色。
// 已完成的中点二次 Bézier 段不再修改。局部重绘仅提交相交的路径块。
private final class NoteEnvelope {
    struct Node {
        let p:CGPoint
        let r:CGFloat
        func mix(_ b:Node,_ t:CGFloat)->Node { Node(p:p+(b.p-p)*t,r:r+(b.r-r)*t) }
    }
    private var chunks:[CGMutablePath] = []
    private var completed = 0
    func reset() { chunks.removeAll(keepingCapacity:true); completed = 0 }
    func capsule(_ a:Node,_ b:Node,_ path:CGMutablePath) {
        let delta = b.p-a.p
        let len = delta.length
        if len <= abs(a.r-b.r)+0.00001 {
            let v = a.r >= b.r ? a : b
            path.move(to:CGPoint(x:v.p.x+v.r,y:v.p.y))
            path.addArc(center:v.p,radius:v.r,startAngle:0,endAngle:2 * .pi,clockwise:false)
        } else {
            let theta = atan2(delta.y,delta.x)
            let alpha = acos((a.r-b.r)/len)
            let lo = theta-alpha, hi = theta+alpha
            let side = CGPoint(x:cos(lo),y:sin(lo))
            path.move(to:a.p+side*a.r)
            path.addLine(to:b.p+side*b.r)
            path.addArc(center:b.p,radius:b.r,startAngle:lo,endAngle:hi,clockwise:false)
            path.addArc(center:a.p,radius:a.r,startAngle:hi,endAngle:lo+2 * .pi,clockwise:false)
        }
        path.closeSubpath()
    }
    func paint(_ m:Mark,_ ctx:CGContext) {
        let n = m.points.count
        guard n > 0 else { return }
        var inverse = CGAffineTransform.identity
        if let profile = m.profile, profile.note?.chisel == true {
            let map = CGAffineTransform(rotationAngle:profile.angle * .pi/180).scaledBy(x:1,y:max(0.35,profile.aspect))
            inverse = map.inverted()
            ctx.concatenate(map)
        }
        func node(_ i:Int)->Node { Node(p:m.points[i].applying(inverse),r:m.sizes[i]*0.5) }
        // 第 i 段由 i-1、i、i+1 决定，只有最后半段为临时几何。
        while completed < n-1 {
            let i = completed
            if i%32 == 0 { chunks.append(CGMutablePath()) }
            let path = chunks[i/32]
            let b = node(i)
            let a = i == 0 ? b : node(i-1).mix(b,0.5)
            let c = b.mix(node(i+1),0.5)
            let bend = (a.p+c.p-b.p*2).length
            let steps = i == 0 ? 1 : min(24,max(1,Int(ceil(sqrt(bend/0.28)))))
            var last = a
            for j in 1...steps {
                let t = CGFloat(j)/CGFloat(steps)
                let v = a.mix(b,t).mix(b.mix(c,t),t)
                capsule(last,v,path)
                last = v
            }
            completed += 1
        }
        let end = node(n-1)
        let tail = CGMutablePath()
        capsule(n > 1 ? node(n-2).mix(end,0.5) : end,end,tail)
        let clip = ctx.boundingBoxOfClipPath
        ctx.beginPath()
        for path in chunks where path.boundingBox.intersects(clip) { ctx.addPath(path) }
        ctx.addPath(tail)
        ctx.fillPath(using:.winding)
    }
}
// 1.6 钢笔：正交于笔尖的压缩由仿射变换实现，整笔只填充一次。
// 起收笔用弧长而非帧数控制，旧版钢笔保留原始圆形包络。
private extension NoteFilter {
    mutating func releaseNib(_ m:inout Mark,_ cfg:GoodnotesPenConfig) {
        guard let last = m.points.last, let lastSize = m.sizes.last else { return }
        if m.points.count == 1 || length < base*0.35 {
            m.sizes[0] = base*0.72
            return
        }
        guard cfg.taperLength > 0 else { return }
        // 短时回看松笔前的速度，避免触点停止上报时尾速突然变为零。
        var arc:CGFloat = 0
        var j = m.points.count-1
        while j > 0 && arc < base*1.8 {
            arc += (m.points[j]-m.points[j-1]).length
            j -= 1
        }
        let u = (last-m.points[j]).unit
        let flick = ease(max(speed,releaseSpeed)*1.7)
        let lift = clamp01((crest-pressure)*3.3)
        let ending = clamp01(0.25+0.53*flick+0.28*lift+0.18*abs(u.y))
        let strength = ending * exp(-max(0,pause-0.034)*16)
        let span = min(length*0.41,base*cfg.taperLength*(0.62+strength*0.75))
        guard span > 0.03 else { return }
        let tip = max(base*0.052,lastSize*(1-cfg.taperDepth*min(1,0.49+0.72*strength)))
        var d:CGFloat = 0
        func shaped(_ w:CGFloat,_ x:CGFloat)->CGFloat {
            let q = clamp01(x/span)
            return tip+(w-tip)*sin(q * .pi/2)
        }
        for i in stride(from:m.points.count-1,through:1,by:-1) {
            let step = (m.points[i]-m.points[i-1]).length
            let prev = m.sizes[i]
            let end = m.points[i]
            m.sizes[i] = shaped(prev,d)
            if step > base*0.28 {
                let steps = min(14,Int(ceil(min(step,span-d)/max(0.06,base*0.22))))
                if steps > 0 {
                    for k in 1...steps {
                        let dx = min(step,span-d)*CGFloat(k)/CGFloat(steps)
                        if dx >= step-0.0001 { break }
                        let t = dx/step
                        let p = end+(m.points[i-1]-end)*t
                        let w = prev+(m.sizes[i-1]-prev)*t
                        m.points.insert(p,at:i)
                        m.sizes.insert(shaped(w,d+dx),at:i)
                    }
                }
            }
            d += step
            if d >= span { break }
        }
    }
}
