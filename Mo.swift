import CryptoKit
import SwiftUI
import PencilKit

@main struct MoXi: App {
    var body: some Scene { WindowGroup { Studio().preferredColorScheme(.light) } }
}

let faces = ["MaShanZheng-Regular","ZhiMangXing-Regular","LiuJianMaoCao-Regular","LongCang-Regular","ZCOOLXiaoWei-Regular","LXGWWenKai-Regular"]
let names = ["马善政楷书","志莽行书","刘建毛草","龙藏体","站酷小薇体","霞鹜文楷"]
let books = [
    ("永字与常用字","永之心水山月风云春秋天地人和静远"),
    ("兰亭集序 · 节选","永和九年岁在癸丑暮春之初会于会稽山阴之兰亭修禊事也群贤毕至少长咸集此地有崇山峻岭茂林修竹"),
    ("千字文 · 节选","天地玄黄宇宙洪荒日月盈昃辰宿列张寒来暑往秋收冬藏闰余成岁律吕调阳云腾致雨露结为霜金生丽水玉出昆冈"),
    ("静夜思","床前明月光疑是地上霜举头望明月低头思故乡"),
    ("春晓","春眠不觉晓处处闻啼鸟夜来风雨声花落知多少"),
    ("登鹳雀楼","白日依山尽黄河入海流欲穷千里目更上一层楼"),
    ("山居秋暝","空山新雨后天气晚来秋明月松间照清泉石上流竹喧归浣女莲动下渔舟随意春芳歇王孙自可留"),
    ("心经 · 节选","观自在菩萨行深般若波罗蜜多时照见五蕴皆空度一切苦厄舍利子色不异空空不异色色即是空空即是色受想行识亦复如是"),
    ("我的字帖",""),
    ("滕王阁序","豫章故郡洪都新府星分翼轸地接衡庐襟三江而带五湖控蛮荆而引瓯越物华天宝龙光射牛斗之墟人杰地灵徐孺下陈蕃之榻雄州雾列俊采星驰台隍枕夷夏之交宾主尽东南之美都督阎公之雅望棨戟遥临宇文新州之懿范襜帷暂驻十旬休假胜友如云千里逢迎高朋满座腾蛟起凤孟学士之词宗紫电青霜王将军之武库家君作宰路出名区童子何知躬逢胜饯|时维九月序属三秋潦水尽而寒潭清烟光凝而暮山紫俨骖騑于上路访风景于崇阿临帝子之长洲得天人之旧馆层峦耸翠上出重霄飞阁流丹下临无地鹤汀凫渚穷岛屿之萦回桂殿兰宫即冈峦之体势|披绣闼俯雕甍山原旷其盈视川泽纡其骇瞩闾阎扑地钟鸣鼎食之家舸舰弥津青雀黄龙之舳云销雨霁彩彻区明落霞与孤鹜齐飞秋水共长天一色渔舟唱晚响穷彭蠡之滨雁阵惊寒声断衡阳之浦|遥襟甫畅逸兴遄飞爽籁发而清风生纤歌凝而白云遏睢园绿竹气凌彭泽之樽邺水朱华光照临川之笔四美具二难并穷睇眄于中天极娱游于暇日天高地迥觉宇宙之无穷兴尽悲来识盈虚之有数望长安于日下目吴会于云间地势极而南溟深天柱高而北辰远关山难越谁悲失路之人萍水相逢尽是他乡之客怀帝阍而不见奉宣室以何年|嗟乎时运不齐命途多舛冯唐易老李广难封屈贾谊于长沙非无圣主窜梁鸿于海曲岂乏明时所赖君子见机达人知命老当益壮宁移白首之心穷且益坚不坠青云之志酌贪泉而觉爽处涸辙以犹欢北海虽赊扶摇可接东隅已逝桑榆非晚孟尝高洁空余报国之情阮籍猖狂岂效穷途之哭|勃三尺微命一介书生无路请缨等终军之弱冠有怀投笔慕宗悫之长风舍簪笏于百龄奉晨昏于万里非谢家之宝树接孟氏之芳邻他日趋庭叨陪鲤对今兹捧袂喜托龙门杨意不逢抚凌云而自惜钟期既遇奏流水以何惭|呜乎胜地不常盛筵难再兰亭已矣梓泽丘墟临别赠言幸承恩于伟饯登高作赋是所望于群公敢竭鄙怀恭疏短引一言均赋四韵俱成请洒潘江各倾陆海云尔|滕王高阁临江渚佩玉鸣鸾罢歌舞画栋朝飞南浦云珠帘暮卷西山雨闲云潭影日悠悠物换星移几度秋阁中帝子今何在槛外长江空自流"),
    ("岳阳楼记","庆历四年春滕子京谪守巴陵郡越明年政通人和百废具兴乃重修岳阳楼增其旧制刻唐贤今人诗赋于其上属予作文以记之|予观夫巴陵胜状在洞庭一湖衔远山吞长江浩浩汤汤横无际涯朝晖夕阴气象万千此则岳阳楼之大观也前人之述备矣然则北通巫峡南极潇湘迁客骚人多会于此览物之情得无异乎|若夫淫雨霏霏连月不开阴风怒号浊浪排空日星隐曜山岳潜形商旅不行樯倾楫摧薄暮冥冥虎啸猿啼登斯楼也则有去国怀乡忧谗畏讥满目萧然感极而悲者矣|至若春和景明波澜不惊上下天光一碧万顷沙鸥翔集锦鳞游泳岸芷汀兰郁郁青青而或长烟一空皓月千里浮光跃金静影沉璧渔歌互答此乐何极登斯楼也则有心旷神怡宠辱偕忘把酒临风其喜洋洋者矣|嗟夫予尝求古仁人之心或异二者之为何哉不以物喜不以己悲居庙堂之高则忧其民处江湖之远则忧其君是进亦忧退亦忧然则何时而乐耶其必曰先天下之忧而忧后天下之乐而乐乎噫微斯人吾谁与归时六年九月十五日"),
    ("陋室铭","山不在高有仙则名水不在深有龙则灵斯是陋室惟吾德馨苔痕上阶绿草色入帘青谈笑有鸿儒往来无白丁可以调素琴阅金经无丝竹之乱耳无案牍之劳形南阳诸葛庐西蜀子云亭孔子云何陋之有"),
    ("爱莲说","水陆草木之花可爱者甚蕃晋陶渊明独爱菊自李唐来世人甚爱牡丹予独爱莲之出淤泥而不染濯清涟而不妖中通外直不蔓不枝香远益清亭亭净植可远观而不可亵玩焉|予谓菊花之隐逸者也牡丹花之富贵者也莲花之君子者也噫菊之爱陶后鲜有闻莲之爱同予者何人牡丹之爱宜乎众矣"),
    ("水调歌头 · 明月几时有","丙辰中秋欢饮达旦大醉作此篇兼怀子由|明月几时有把酒问青天不知天上宫阙今夕是何年我欲乘风归去又恐琼楼玉宇高处不胜寒起舞弄清影何似在人间|转朱阁低绮户照无眠不应有恨何事长向别时圆人有悲欢离合月有阴晴圆缺此事古难全但愿人长久千里共婵娟")
]
let pages = books.map { $0.1.filter { $0 != "|" }.map(String.init) }
extension Color {
    init(rgb: Int) { self.init(red: Double(rgb >> 16)/255, green: Double((rgb >> 8)&255)/255, blue: Double(rgb&255)/255) }
}
let inks = [0x212724,0xb53b2d,0x99621e,0x276055,0x315b88,0x735486].map(Color.init(rgb:))
let seal = inks[1], paper = Color(rgb:0xfffdf6)
let folder = URL.documentsDirectory

struct Mark: Codable {
    var points: [CGPoint]
    var sizes: [CGFloat]
    let rgba: [CGFloat]
    let erase: Bool
    var angles:[CGFloat]? = nil
    var profile:InkProfile? = nil
    var speeds:[CGFloat]? = nil
    func paint(_ ctx: CGContext,cache:InkOutline? = nil) {
        guard let first = points.first, points.count == sizes.count, rgba.count == 4 else { return }
        ctx.saveGState()
        defer { ctx.restoreGState() }
        if erase { ctx.setBlendMode(.clear) }
        let ink = UIColor(red:rgba[0],green:rgba[1],blue:rgba[2],alpha:rgba[3]).cgColor
        ctx.setStrokeColor(ink)
        ctx.setFillColor(ink)
        if profile != nil {
            (cache ?? InkOutline()).paint(self,ctx)
            return
        }
        // v1.3 及更早版本的笔迹只走兼容分支。
        ctx.setLineCap(.round)
        if let angles, angles.count == points.count {
            var previous = first
            var radius = sizes[0]
            var direction = angles[0]
            ctx.beginPath()
            for i in points.indices {
                let p = points[i]
                let distance = hypot(p.x-previous.x,p.y-previous.y)
                guard distance.isFinite else { continue }
                let steps = max(1,Int(min(160,ceil(distance/max(0.45,min(radius,sizes[i])*0.075)))))
                let delta = atan2(sin(angles[i]-direction),cos(angles[i]-direction))
                for j in 1...steps {
                    let t = CGFloat(j)/CGFloat(steps)
                    let w = (radius+(sizes[i]-radius)*t)*0.5
                    let a = direction+delta*t
                    let x = previous.x+(p.x-previous.x)*t
                    let y = previous.y+(p.y-previous.y)*t
                    var transform = CGAffineTransform(translationX:x,y:y).rotated(by:a)
                    ctx.addPath(CGPath(ellipseIn:CGRect(x:-w,y:-w*0.43,width:w*2,height:w*0.86),transform:&transform))
                }
                previous = p
                radius = sizes[i]
                direction = angles[i]
            }
            ctx.fillPath()
            return
        }
        let r = sizes[0]/2
        ctx.fillEllipse(in:CGRect(x:first.x-r,y:first.y-r,width:r*2,height:r*2))
        for i in points.indices.dropFirst() {
            ctx.setLineWidth((sizes[i-1]+sizes[i])/2)
            ctx.move(to:points[i-1])
            ctx.addLine(to:points[i])
            ctx.strokePath()
        }
    }
}
// 依次提交原子写入；打开、导出前通过同一队列读取，避免读到上一笔。
private enum InkFiles {
    static let io = DispatchQueue(label:"studio.moxi.ink",qos:.userInitiated)
    static func read(_ url:URL) throws -> Page? {
        try io.sync {
            guard FileManager.default.fileExists(atPath:url.path) else { return nil }
            return try JSONDecoder().decode(Page.self,from:Data(contentsOf:url))
        }
    }
    static func write(_ page:Page,to url:URL,failed:@escaping ()->Void) {
        io.async {
            do { try JSONEncoder().encode(page).write(to:url,options:.atomic) }
            catch { DispatchQueue.main.async { failed() } }
        }
    }
}
private struct Page: Codable {
    var legacy = true
    var marks:[Mark] = []
}
@MainActor final class PencilRouter:NSObject,UIPencilInteractionDelegate {
    var action:(UIPencilPreferredAction)->Void = { _ in }
    var tapEraser = true
    private var last = -Double.infinity
    func attach(_ host:UIView) {
        guard !host.interactions.contains(where:{ $0 is UIPencilInteraction }) else { return }
        let interaction = UIPencilInteraction()
        interaction.delegate = self
        host.addInteraction(interaction)
    }
    func tap(at time:Double) {
        guard time-last > 0.18 else { return }
        last = time
        action(tapEraser ? .switchEraser : UIPencilInteraction.preferredTapAction)
    }
    func pencilInteractionDidTap(_ interaction:UIPencilInteraction) { tap(at:ProcessInfo.processInfo.systemUptime) }
    @available(iOS 17.5,*)
    func pencilInteraction(_ interaction:UIPencilInteraction,didReceiveTap tap:UIPencilInteraction.Tap) {
        self.tap(at:ProcessInfo.processInfo.systemUptime)
    }
    @available(iOS 17.5,*)
    func pencilInteraction(_ interaction:UIPencilInteraction,didReceiveSqueeze squeeze:UIPencilInteraction.Squeeze) {
        if squeeze.phase == .ended { action(UIPencilInteraction.preferredSqueezeAction) }
    }
}
final class Sheet: UIView {
    let router = PencilRouter()
    var straighten = true
    var delay = 0.55
    private var timer:Timer?
    private var anchor = CGPoint.zero
    private var snapped = false
    var onCommit:(()->Void)?
    var continuous = false
    private func stopHold() {
        timer?.invalidate()
        timer = nil
        snapped = false
    }
    private func watch(_ point:CGPoint) {
        guard straighten, active != nil, !snapped, pen != 3, let start = live?.points.first else { return }
        if timer != nil && hypot(point.x-anchor.x,point.y-anchor.y) < (continuous ? 1.8 : 4) { return }
        timer?.invalidate()
        timer = nil
        guard hypot(point.x-start.x,point.y-start.y) >= (continuous ? 7 : 16) else { return }
        anchor = point
        let hold = Timer(timeInterval:delay,repeats:false) { [weak self] _ in
            MainActor.assumeIsolated {
                guard let self, self.straighten, self.active != nil, let end = self.live?.points.last else { return }
                self.snapped = true
                self.align(end)
                if #available(iOS 17.5,*), self.haptics, self.window != nil {
                    UICanvasFeedbackGenerator(view:self).alignmentOccurred(at:end)
                }
            }
        }
        timer = hold
        RunLoop.main.add(hold,forMode:.common)
    }
    private func align(_ end:CGPoint) {
        guard var m = live, let start = m.points.first, m.points.count > 1 else { return }
        for i in m.points.indices {
            let t = CGFloat(i)/CGFloat(m.points.count-1)
            m.points[i] = CGPoint(x:start.x+t*(end.x-start.x),y:start.y+t*(end.y-start.y))
        }
        contour.reset()
        live = m
        setNeedsDisplay()
    }
    var haptics = true
    var sharpness:CGFloat = 1
    private let pointer = CAShapeLayer()
    func connect() {
        guard pointer.superlayer == nil else { return }
        if !continuous { router.attach(self) }
        let hover = UIHoverGestureRecognizer(target:self,action:#selector(preview(_:)))
        hover.allowedTouchTypes = [NSNumber(value:UITouch.TouchType.pencil.rawValue)]
        addGestureRecognizer(hover)
        pointer.isHidden = true
        layer.addSublayer(pointer)
    }
    @objc private func preview(_ g:UIHoverGestureRecognizer) {
        guard active == nil, g.state == .began || g.state == .changed else { pointer.isHidden = true; return }
        var angle = InkProfile.preset(pen).angle * .pi/180 + sin(g.azimuthAngle(in:self))*abs(cos(g.altitudeAngle))*0.22
        if #available(iOS 17.5,*) {
            guard UIPencilInteraction.prefersHoverToolPreview else { pointer.isHidden = true; return }
            if pen == 4 { angle = (-28+9*sin(g.azimuthAngle(in:self))*abs(cos(g.altitudeAngle))+14*sin(g.rollAngle)) * .pi/180 }
            else { angle += g.rollAngle }
        }
        let w = pen == 3 ? max(continuous ? 7 : 26,thickness*2) : thickness*(InkProfile.preset(pen).note?.baseScale ?? 1)
        let h = w * InkProfile.preset(pen).aspect
        guard angle.isFinite else { return }
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        pointer.position = g.location(in:self)
        pointer.setAffineTransform(.init(rotationAngle:angle))
        pointer.path = UIBezierPath(ovalIn:CGRect(x:-w/2,y:-h/2,width:w,height:h)).cgPath
        pointer.strokeColor = (pen == 3 ? UIColor.gray : ink).cgColor
        pointer.fillColor = ink.withAlphaComponent(pen == 3 ? 0 : 0.22).cgColor
        pointer.isHidden = false
        CATransaction.commit()
    }
    private let contour = InkOutline()
    private var dynamics = InkDynamics()
    private var timestamp:Double = 0
    private var tilt:CGFloat = 0
    private var azimuth:CGFloat = 0
    private var roll:CGFloat = 0
    private func read(_ t:UITouch, first:Bool = false) {
        pointer.isHidden = true
        timestamp = t.timestamp
        tilt = 0.35
        azimuth = 0
        roll = 0
        if t.type == .pencil {
            azimuth = t.azimuthAngle(in:self)
            tilt = abs(cos(t.altitudeAngle))
            if #available(iOS 17.5,*) { roll = t.rollAngle }
        }
    }
    private var url:URL?
    private var page = Page()
    private var previous:[Page] = []
    private var redoPages:[Page] = []
    private var base:UIImage?
    private var cached:UIImage?
    private var active:UITouch?
    private var live:Mark?
    var failed: () -> Void = {}
    var pencilOnly = false
    var pen = 0
    var ink = UIColor.black
    var thickness:CGFloat = 16
    private let area = CGRect(x:0,y:0,width:600,height:600)
    func open(_ id:String) {
        let dest = folder.appendingPathComponent(id+".ink")
        guard dest != url else { return }
        stopHold()
        active = nil
        live = nil
        previous = []
        redoPages = []
        url = dest
        page = Page()
        base = nil
        do { page = try InkFiles.read(dest) ?? Page() }
        catch { url = nil; DispatchQueue.main.async { self.failed() } }
        if page.legacy, let data = try? Data(contentsOf:folder.appendingPathComponent(id+".drawing")),
           let old = try? PKDrawing(data:data), !old.strokes.isEmpty {
            base = old.image(from:area,scale:3)
        }
        refresh()
    }
    private func refresh(adding mark:Mark? = nil) {
        let format = UIGraphicsImageRendererFormat()
        format.scale = continuous ? 2 : 3
        format.opaque = false
        cached = UIGraphicsImageRenderer(size:area.size,format:format).image { context in
            if let mark, let cached = self.cached { cached.draw(in:area); mark.paint(context.cgContext); return }
            if page.legacy { base?.draw(in:area) }
            for mark in page.marks { mark.paint(context.cgContext) }
        }
        setNeedsDisplay()
    }
    private func save(adding mark:Mark? = nil) {
        refresh(adding:mark)
        guard let url else { return }
        InkFiles.write(page,to:url,failed:failed)
    }
    func undo() {
        guard let value = previous.popLast() else { return }
        redoPages.append(page)
        page = value
        save()
    }
    func redo() {
        guard let value = redoPages.popLast() else { return }
        previous.append(page)
        page = value
        save()
    }
    private func remember() {
        previous.append(page)
        if previous.count > 80 { previous.removeFirst() }
        redoPages.removeAll()
    }
    func clearInk() {
        remember()
        page = Page(legacy:false)
        save()
    }
    func render() { cached?.draw(in:area) }
    override func draw(_ rect:CGRect) {
        guard let ctx = UIGraphicsGetCurrentContext() else { return }
        ctx.clear(rect)
        render()
        live?.paint(ctx,cache:contour)
    }
    func beginLine(at p:CGPoint, pressure:CGFloat) {
        var r:CGFloat = 0, g:CGFloat = 0, b:CGFloat = 0, a:CGFloat = 1
        ink.getRed(&r,green:&g,blue:&b,alpha:&a)
        var profile = InkProfile.preset(pen)
        if profile.note?.chisel == true {
            profile.angle += 9*sin(azimuth)*tilt+14*sin(roll)
            profile.aspect = min(0.78,max(0.55,0.74-tilt*0.20))
        }
        profile.tail *= sharpness
        profile.note?.taperLength *= sharpness
        contour.reset()
        dynamics = InkDynamics()
        live = Mark(points:[],sizes:[],rgba:[r,g,b,pen == 2 ? 0.78 : a],erase:pen == 3,angles:[],profile:profile,speeds:[])
        extendLine(to:p,pressure:pressure)
    }
    func extendLine(to point:CGPoint,pressure:CGFloat,up:Bool = false) {
        guard point.x.isFinite,point.y.isFinite,live != nil else { return }
        if snapped { align(point); return }
        if !up { watch(point) }
        let previousPoint = live?.points.last
        dynamics.feed(&live!,point:point,time:timestamp,pressure:pressure,tilt:tilt,azimuth:azimuth,
                      roll:roll,size:thickness,small:continuous,up:up)
        // 最近几个控制点可能改变曲线末端，较早的轮廓继续使用缓存。
        let pad = max(20,thickness*4)
        var dirty = CGRect(origin:previousPoint ?? point,size:.zero)
        for p in live!.points.suffix(5) { dirty = dirty.union(CGRect(origin:p,size:.zero)) }
        setNeedsDisplay(dirty.insetBy(dx:-pad,dy:-pad))
    }
    func finishLine() {
        defer { stopHold(); active = nil; live = nil; setNeedsDisplay() }
        guard var mark = live, !mark.points.isEmpty else { return }
        dynamics.lift(&mark,snapped:snapped)
        if #available(iOS 17.5,*), haptics, active?.type == .pencil, window != nil, let p = mark.points.last {
            UICanvasFeedbackGenerator(view:self).pathCompleted(at:p)
        }
        remember()
        page.marks.append(mark)
        save(adding:mark)
        onCommit?()
    }
    private func pressure(_ touch:UITouch) -> CGFloat {
        guard touch.type == .pencil, touch.maximumPossibleForce > 0 else { return 0 }
        return touch.force/touch.maximumPossibleForce
    }
    override func touchesBegan(_ touches:Set<UITouch>,with event:UIEvent?) {
        guard let t = touches.first(where:{$0.type == .pencil}) ?? touches.first,
              !pencilOnly || t.type == .pencil else { return }
        if let old = active, old.type == .pencil || t.type != .pencil { return }
        stopHold()
        active = t
        read(t,first:true)
        beginLine(at:t.location(in:self),pressure:pressure(t))
    }
    override func touchesMoved(_ touches:Set<UITouch>,with event:UIEvent?) {
        guard let t = active, touches.contains(t) else { return }
        for sample in event?.coalescedTouches(for:t) ?? [t] {
            read(sample)
            extendLine(to:sample.location(in:self),pressure:pressure(sample))
        }
    }
    override func touchesEnded(_ touches:Set<UITouch>,with event:UIEvent?) {
        guard let t = active, touches.contains(t) else { return }
        read(t)
        extendLine(to:t.location(in:self),pressure:pressure(t),up:true)
        finishLine()
    }
    override func touchesCancelled(_ touches:Set<UITouch>,with event:UIEvent?) {
        if let t = active, touches.contains(t) { stopHold(); active = nil; live = nil; setNeedsDisplay() }
    }
}
struct Writing: UIViewRepresentable {
    let view: Sheet
    let key: String
    let pen: Int
    let color: Color
    let width: Double
    let pencilOnly: Bool
    let sharpness:Double
    let haptics:Bool
    let straighten:Bool
    let delay:Double
    func makeUIView(context:Context) -> Sheet {
        view.connect()
        view.isOpaque = false
        view.backgroundColor = .clear
        view.isMultipleTouchEnabled = true
        view.overrideUserInterfaceStyle = .light
        return view
    }
    func updateUIView(_ v:Sheet, context:Context) {
        v.straighten = straighten
        v.delay = delay
        v.sharpness = sharpness
        v.haptics = haptics
        v.open(key)
        v.pencilOnly = pencilOnly
        v.ink = UIColor(color)
        v.thickness = width
        v.pen = pen
    }
}
struct Guide: View {
    let letter:String
    let face:Int
    let grid:Int
    let fade:Double
    var body: some View {
        ZStack {
            paper
            if grid != 2 {
                Path { path in
                    func line(_ x:CGFloat,_ y:CGFloat,_ a:CGFloat,_ b:CGFloat) {
                        path.move(to:.init(x:x,y:y))
                        path.addLine(to:.init(x:a,y:b))
                    }
                    line(0,300,600,300)
                    line(300,0,300,600)
                    if grid == 0 { line(0,0,600,600); line(0,600,600,0) }
                }.stroke(seal.opacity(0.42),style:StrokeStyle(lineWidth:1.2,dash:[8,7]))
                Rectangle().strokeBorder(seal.opacity(0.6),lineWidth:2)
                Rectangle().strokeBorder(seal.opacity(0.35),lineWidth:1).padding(6)
            }
            Text(letter).font(.custom(faces[face],fixedSize:510)).foregroundStyle(inks[0].opacity(fade)).lineLimit(1).minimumScaleFactor(0.7)
        }.frame(width:600,height:600)
    }
}
struct Studio: View {
    @AppStorage("face") var face = 5
    @AppStorage("book") var book = 9
    @AppStorage("position") var pos = 0
    @AppStorage("custom") var custom = ""
    @AppStorage("grid") var grid = 0
    @AppStorage("fade") var fade = 0.24
    @AppStorage("width") var width = 16.0
    @State var sheet = Sheet()
    @AppStorage("pen13") var pen = 4
    @AppStorage("long13") var long = true
    @AppStorage("straighten") var straighten = true
    @AppStorage("delay") var delay = 0.55
    @State var scroll = LongPaper()
    @State var jump = 0
    @State var pdfShare:PDFShare?
    @State var confirmClear = false
    @AppStorage("last13") var lastPen = 4
    @State var color = inks[0]
    @AppStorage("onlyPen") var pencilOnly = UIPencilInteraction.prefersPencilOnlyDrawing
    @AppStorage("sharpness") var sharpness = 1.0
    @AppStorage("eraser14") var tapEraser = true
    @AppStorage("haptics") var haptics = true
    @AppStorage("customTitle") var customTitle = "我的字帖"
    @State var library = false
    @State var quick = false
    @State var previousPen = 1
    @State var customChars:[String] = (UserDefaults.standard.string(forKey:"custom") ?? "").map(String.init)
    func load(_ item:Article) {
        let text = item.practice
        guard !text.isEmpty else { return }
        customChars = text.map(String.init)
        custom = text
        customTitle = item.title
        pos = 0
        jump += 1
        book = 8
        face = 5
    }
    func pencil(_ action:UIPencilPreferredAction) {
        switch action {
        case .switchEraser:
            if pen == 3 { pen = lastPen == 3 ? 4 : lastPen } else { lastPen = pen; pen = 3 }
        case .switchPrevious: pen = previousPen
        case .showInkAttributes,.showColorPalette: quick.toggle()
        default:
            if #available(iOS 17.5,*), action == .showContextualPalette { quick.toggle() }
        }
    }
    @State var hidden = false
    @State var draft = ""
    @State var editing = false
    @State var failed = false
    @State var share: Export?
    var chars:[String] { book == 8 && !customChars.isEmpty ? customChars : pages[book == 8 ? 0 : book] }
    var index:Int { max(0,min(pos,chars.count-1)) }
    var current:String { chars[index] }
    var customID:String { book == 8 ? SHA256.hash(data:Data(custom.utf8)).prefix(12).map { String(format:"%02x",$0) }.joined() : "" }
    var key:String { "\(customID)\(book)-\(face)-\(index)-"+current.utf8.map{String($0,radix:16)}.joined() }
    var guide:Guide { Guide(letter:current,face:face,grid:grid,fade:hidden ? 0 : fade) }
    var header: some View {
        HStack(spacing:14) {
            Text("墨习").font(.custom(faces[0],fixedSize:34))
            Menu {
                Section("名篇 · 正楷") {
                    ForEach(9..<books.count,id:\.self) { i in
                        Button(books[i].0) { pos = 0; jump += 1; book = i; face = 5 }
                    }
                }
                ForEach(0..<8,id:\.self) { i in
                    Button(books[i].0) { pos = 0; jump += 1; book = i }
                }
                if !custom.isEmpty { Button(customTitle) { pos = 0; jump += 1; book = 8 } }
                Button("输入新内容",systemImage:"square.and.pencil") { draft = custom.count <= 500 ? custom : ""; editing = true }
            } label: {
                HStack { Image(systemName:"books.vertical"); Text(book == 8 ? customTitle : books[book].0); Image(systemName:"chevron.down").font(.caption) }
            }
            Button("书库",systemImage:"books.vertical.fill") { library = true }
            Button("笔锋",systemImage:"paintbrush.pointed") { quick.toggle() }
                .popover(isPresented:$quick) {
                    VStack(spacing:18) {
                        Text("笔锋与工具").font(.headline)
                        pens
                        palette
                        thickness
                        HStack { Text("收锋"); Slider(value:$sharpness,in:0...1.5); Text("\(Int(sharpness*100))%") }
                        Toggle("长按拉直",isOn:$straighten)
                        if straighten {
                            HStack { Text("停笔"); Slider(value:$delay,in:0.3...1,step:0.05); Text(String(format:"%.2f 秒",delay)) }
                        }
                        Toggle("双击切换橡皮",isOn:$tapEraser)
                        Toggle("收笔触感 · Pencil Pro",isOn:$haptics)
                        Text("钢笔使用斜切笔尖，轻提收尖，慢停留圆。中性笔适合小字，柔笔更饱满。点笔型右侧的更多按钮可选毛笔、秀丽笔和铅笔。关闭双击切换橡皮后，双击跟随系统设置。").font(.footnote).foregroundStyle(.secondary)
                        tools
                    }.frame(width:310).padding().tint(seal)
                }
            if book == 8 && chars.count > 50 {
                Menu("跳转") {
                    ForEach(Array(stride(from:0,to:chars.count,by:50)),id:\.self) { i in
                        Button("\(i+1)  "+chars.dropFirst(i).prefix(6).joined()) { jump += 1; pos = i }
                    }
                }
            }
            if book >= 9 {
                Menu("选段") {
                    let parts = books[book].1.split(separator:"|")
                    ForEach(parts.indices,id:\.self) { n in
                        Button("\(n+1)  "+String(parts[n].prefix(9))+"…") {
                            jump += 1; pos = parts.prefix(n).reduce(0) { $0 + $1.count }
                        }
                    }
                }
            }
            Spacer()
            Button(hidden ? "显示范字" : "隐藏范字", systemImage:hidden ? "eye.slash":"eye") { hidden.toggle() }
            Button("分享",systemImage:"square.and.arrow.up") { export() }
            Menu {
                Picker("格线",selection:$grid) { Text("米字格").tag(0); Text("田字格").tag(1); Text("空白").tag(2) }
                Toggle("长按拉直",isOn:$straighten)
                Toggle("仅用 Apple Pencil 书写",isOn:$pencilOnly)
            } label: { Image(systemName:"ellipsis.circle") }
        }.lineLimit(1).minimumScaleFactor(0.65)
    }
    var palette: some View {
        HStack(spacing:9) {
            ForEach(inks.indices,id:\.self) { i in
                Button { color = inks[i]; pen = lastPen } label: {
                    Circle().fill(inks[i]).frame(width:28,height:28).padding(3)
                        .overlay(Circle().stroke(inks[i],lineWidth:color == inks[i] && pen != 3 ? 2 : 0))
                }.accessibilityLabel(["墨黑","朱砂","赭石","松绿","靛蓝","藤紫"][i])
            }
            ColorPicker("自选颜色",selection:$color,supportsOpacity:false).labelsHidden().onChange(of:color) { pen = lastPen }
        }
    }
    var tools: some View {
        HStack {
            Button("撤销",systemImage:"arrow.uturn.backward") { if long { scroll.step(false) } else { sheet.undo() } }
            Spacer()
            Button("重做",systemImage:"arrow.uturn.forward") { if long { scroll.step(true) } else { sheet.redo() } }
            Spacer()
            Button("清空",systemImage:"trash") { if long { confirmClear = true } else { sheet.clearInk() } }.foregroundStyle(seal)
        }.font(.callout)
    }
    var pens: some View {
        HStack(spacing:5) {
        Picker("笔型",selection:$pen) {
            ForEach([4,1,6,3],id:\.self) { i in Text(["毛笔","中性","铅笔","橡皮","钢笔","秀丽","柔笔"][i]).tag(i) }
            if [0,2,5].contains(pen) { Text(pen == 0 ? "毛笔" : pen == 2 ? "铅笔" : "秀丽").tag(pen) }
        }.pickerStyle(.segmented)
        Menu {
            Button("毛笔") { pen = 0 }
            Button("秀丽笔") { pen = 5 }
            Button("铅笔") { pen = 2 }
        } label: { Image(systemName:"ellipsis.circle").frame(width:30,height:34) }.accessibilityLabel("更多笔型")
        }
    }
    var thickness: some View {
        HStack { Text("粗细"); Slider(value:$width,in:1...40,step:1); Text("\(Int(width))").monospacedDigit().frame(width:26) }.disabled(pen == 3)
    }
    var opacityControl: some View {
        HStack { Text("范字"); Slider(value:$fade,in:0...0.85).onChange(of:fade) { hidden = false }; Text("\(Int(fade*100))%").monospacedDigit() }
    }
    var styles:some View {
        HStack(spacing:6) {
            ForEach([5,0,1,2,3,4],id:\.self) { i in
                Button { face = i } label: {
                    Text(current).font(.custom(faces[i],fixedSize:30)).frame(maxWidth:.infinity,minHeight:52)
                        .foregroundStyle(face == i ? paper : inks[0])
                        .background(face == i ? inks[0] : Color(rgb:0xefece2),in:RoundedRectangle(cornerRadius:7))
                }.accessibilityLabel(names[i])
            }
        }
    }
    func panel(_ wide:Bool) -> some View {
        VStack(spacing:wide ? 18 : 10) {
            if wide {
                HStack { Text("书体").foregroundStyle(.secondary); Spacer(); Text(names[face]) }
                styles
                opacityControl
                Divider()
                pens
                palette
                thickness
                Divider()
                tools
            } else {
                HStack(spacing:22) { styles; VStack { Text(names[face]); opacityControl } }
                HStack(spacing:22) { pens; thickness }
                HStack(spacing:22) { palette; tools }
            }
        }.font(.callout).padding(16).background(paper,in:RoundedRectangle(cornerRadius:16))
    }
    var strip:some View {
        HStack {
            Button { pos = index-1 } label: { Image(systemName:"chevron.left").frame(width:38,height:44) }.disabled(index == 0)
            ScrollViewReader { proxy in
                ScrollView(.horizontal,showsIndicators:false) {
                    LazyHStack(spacing:7) {
                        ForEach(chars.indices,id:\.self) { i in
                            Button { pos = i } label: {
                                Text(chars[i]).font(.custom(faces[face],fixedSize:30)).frame(width:46,height:46)
                                    .foregroundStyle(index == i ? paper : inks[0])
                                    .background(index == i ? seal : paper,in:RoundedRectangle(cornerRadius:7))
                            }.id(i)
                        }
                    }
                }.onChange(of:key,initial:true) { proxy.scrollTo(index,anchor:.center) }
            }
            Button { pos = index+1 } label: { Image(systemName:"chevron.right").frame(width:38,height:44) }.disabled(index == chars.count-1)
            Text("\(index+1) / \(chars.count)").font(.callout.monospacedDigit()).fixedSize()
        }.frame(height:54)
    }
    var whole:some View {
        let spec = ScrollStyle(chars:chars,id:"scroll-\(customID)-\(book)-\(face)",grid:grid,face:face,fade:hidden ? 0 : fade)
        return LongBoard(scroll:scroll,spec:spec,jump:jump,target:index,only:pencilOnly) { [flag = $failed,pencilOnly,sharpness,haptics,pen,color,width,delay,straighten] s in
            s.failed = { flag.wrappedValue = true }
            s.pencilOnly = pencilOnly
            s.sharpness = sharpness
            s.haptics = haptics
            s.pen = pen
            s.ink = UIColor(color)
            s.thickness = width/6
            s.delay = delay
            s.straighten = straighten
        }.background(paper).clipped()
    }
    @ViewBuilder var board:some View {
        if long { whole } else { single }
    }
    var single:some View {
        GeometryReader { geo in
            ZStack {
                guide
                Writing(view:sheet,key:key,pen:pen,color:color,width:width,pencilOnly:pencilOnly,sharpness:sharpness,haptics:haptics,straighten:straighten,delay:delay).frame(width:600,height:600)
            }.frame(width:600,height:600).clipped()
                .scaleEffect(min(geo.size.width,geo.size.height)/600)
                .position(x:geo.size.width/2,y:geo.size.height/2)
        }
    }
    var clean:String { String(draft.filter { $0.isLetter || $0.isNumber }.prefix(500)) }
    var body:some View {
        GeometryReader { geo in
            let wide = geo.size.width > geo.size.height && geo.size.width > 740
            VStack(spacing:14) {
                header
                HStack(spacing:14) {
                    Picker("练习模式",selection:$long) {
                        Text("单字").tag(false)
                        Text("整篇").tag(true)
                    }.pickerStyle(.segmented).frame(maxWidth:168)
                    if long {
                        Text(pencilOnly ? "单指滑纸" : "双指滑纸").foregroundStyle(.secondary)
                        Text("共 \(chars.count) 字").foregroundStyle(.secondary)
                        Button("回篇首") { pos = 0; jump += 1 }
                    }
                    Spacer()
                    Toggle("长按拉直",isOn:$straighten).fixedSize()
                }.font(.callout).lineLimit(1).minimumScaleFactor(0.6)
                if pencilOnly { Button("当前仅限 Apple Pencil · 点此恢复手写") { pencilOnly = false } }
                if wide {
                    HStack(spacing:25) { board; ScrollView { panel(true) }.frame(width:328).frame(maxHeight:460) }
                } else {
                    board
                    if geo.size.width < 610 { ScrollView { panel(true) }.frame(height:180) }
                    else { panel(false) }
                }
                if !long { strip }
            }.padding(20)
        }.background(Color(rgb:0xf1eee5)).foregroundStyle(inks[0]).tint(seal)
        .onAppear {
            sheet.failed = { [flag = $failed] in flag.wrappedValue = true }
            sheet.router.action = pencil
            scroll.router.action = pencil
            sheet.router.tapEraser = tapEraser
            scroll.router.tapEraser = tapEraser
            scroll.progress = { [position = $pos] in position.wrappedValue = $0 }
        }
        .onReceive(NotificationCenter.default.publisher(for:UIApplication.didEnterBackgroundNotification)) { _ in InkFiles.io.sync {} }
        .onDisappear {
            sheet.router.action = { _ in }
            scroll.router.action = { _ in }
            scroll.configure = nil
            scroll.progress = { _ in }
        }
        .onChange(of:tapEraser) { sheet.router.tapEraser = tapEraser; scroll.router.tapEraser = tapEraser }
        .onChange(of:long) { jump += 1 }
        .onChange(of:pen) { old,new in previousPen = old; if new != 3 { lastPen = new } }
        .sheet(item:$pdfShare) { PDFActivity(url:$0.url) }
        .confirmationDialog("清空顶部所在的六行笔迹？",isPresented:$confirmClear,titleVisibility:.visible) {
            Button("清空这六行",role:.destructive) { scroll.clearCurrent() }
        }
        .sheet(isPresented:$library) { LibraryView(choose:load).tint(seal) }
        .alert("无法读写笔迹，请检查文件与可用空间",isPresented:$failed) { Button("好") {} }
        .sheet(isPresented:$editing) {
            NavigationStack {
                VStack(alignment:.leading) {
                    Text("最多 500 字。临时输入将替换当前自定义内容，长期保存请使用书库。").foregroundStyle(.secondary)
                    TextEditor(text:$draft).font(.title2)
                }.padding().navigationTitle("我的字帖").toolbar {
                    ToolbarItem(placement:.cancellationAction) { Button("取消") { editing = false } }
                    ToolbarItem(placement:.confirmationAction) {
                        Button("开始练习") { load(Article(title:"我的字帖",text:clean,source:"")); editing = false }.disabled(clean.isEmpty)
                    }
                }
            }
        }.sheet(item:$share) { Activity(image:$0.image) }
    }
    @MainActor func export() {
        if long {
            if let url = scroll.pdf() { pdfShare = PDFShare(url:url) } else { failed = true }
            return
        }
        let renderer = ImageRenderer(content:guide)
        renderer.scale = 3
        guard let bg = renderer.uiImage else { return }
        let frame = CGRect(x:0,y:0,width:600,height:600)
        let fmt = UIGraphicsImageRendererFormat()
        fmt.scale = 3
        share = Export(image:UIGraphicsImageRenderer(size:frame.size,format:fmt).image { _ in
            bg.draw(in:frame)
            sheet.render()
        })
    }
}
struct Export: Identifiable { let id = UUID(); let image:UIImage }
struct Activity:UIViewControllerRepresentable {
    let image:UIImage
    func makeUIViewController(context:Context) -> UIActivityViewController { UIActivityViewController(activityItems:[image],applicationActivities:nil) }
    func updateUIViewController(_ c:UIActivityViewController,context:Context) {}
}

import WebKit

struct Article:Identifiable,Codable {
    var id = UUID()
    var title:String
    var text:String
    var source:String
    var practice:String { text.filter { $0.isLetter || $0.isNumber } }
    static let url = folder.appendingPathComponent("Library.json")
    static func load() throws -> [Article] {
        guard FileManager.default.fileExists(atPath:url.path) else { return [] }
        return try JSONDecoder().decode([Article].self,from:Data(contentsOf:url))
    }
    static func store(_ items:[Article]) throws {
        try JSONEncoder().encode(items).write(to:url,options:.atomic)
    }
}
struct Hit:Decodable,Identifiable {
    let pageid:Int
    let title:String
    let snippet:String?
    var id:Int { pageid }
}
enum Poetry {
    struct Results:Decodable {
        struct Query:Decodable {
            struct Page:Decodable { let extract:String? }
            var search:[Hit]?
            var pages:[Page]?
        }
        var query:Query
    }
    static func query(_ items:[String:String]) async throws -> Results.Query {
        var url = URLComponents(string:"https://zh.wikisource.org/w/api.php")!
        let all = items.merging(["action":"query","format":"json","formatversion":"2","variant":"zh-hans"]) { a,_ in a }
        url.queryItems = all.map { URLQueryItem(name:$0.key,value:$0.value) }
        var request = URLRequest(url:url.url!,timeoutInterval:20)
        request.setValue("MoXi/1.2 (iPad calligraphy reader; interactive search)",forHTTPHeaderField:"User-Agent")
        let (data,response) = try await URLSession.shared.data(for:request)
        guard (response as? HTTPURLResponse)?.statusCode == 200 else { throw URLError(.badServerResponse) }
        return try JSONDecoder().decode(Results.self,from:data).query
    }
    static func search(_ term:String) async throws -> [Hit] {
        try await query(["list":"search","srsearch":term,"srlimit":"25"]).search ?? []
    }
    static func fetch(_ item:Hit) async throws -> Article {
        let body = try await query(["prop":"extracts","explaintext":"1","pageids":String(item.id),"redirects":"1"]).pages?.first?.extract ?? ""
        guard !body.isEmpty else { throw URLError(.cannotParseResponse) }
        return Article(title:item.title,text:String(body.prefix(30000)).trimmingCharacters(in:.whitespacesAndNewlines),source:"https://zh.wikisource.org/?curid=\(item.id)")
    }
}
struct Site: UIViewRepresentable {
    let web:WKWebView
    func makeUIView(context:Context) -> WKWebView {
        web.allowsBackForwardNavigationGestures = true
        web.load(URLRequest(url:URL(string:"https://www.guwendao.net/")!))
        return web
    }
    func updateUIView(_ view:WKWebView,context:Context) {}
}
struct Reader:View {
    let receive:(Article)->Void
    @Environment(\.dismiss) var dismiss
    @State private var web = WKWebView()
    @State private var hint = "长按选中诗文，再点「取选文」。也可复制后回书库粘贴。"
    @State private var link = ""
    var body:some View {
        NavigationStack {
            HStack {
                Button("后退") { web.goBack() }
                TextField("粘贴 HTTPS 文章链接",text:$link).textFieldStyle(.roundedBorder).textInputAutocapitalization(.never)
                Button("打开") {
                    guard let url = URL(string:link.trimmingCharacters(in:.whitespacesAndNewlines)),url.scheme == "https",url.host != nil else { hint = "请输入有效的 HTTPS 网址"; return }
                    web.load(URLRequest(url:url))
                }
            }.padding(.horizontal)
            Text(hint).font(.footnote)
            Site(web:web)
            .navigationTitle("古文岛 · 网页选文").navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement:.cancellationAction) { Button("关闭") { dismiss() } }
                ToolbarItem(placement:.confirmationAction) {
                    Button("取选文") {
                        web.evaluateJavaScript("window.getSelection().toString()") { value,_ in
                            guard let text = value as? String,!text.isEmpty else { hint = "没有读到选文，请长按正文并拖动选择范围。"; return }
                            var source = URLComponents(url:web.url ?? URL(fileURLWithPath:"/"),resolvingAgainstBaseURL:false)
                            source?.query = nil
                            source?.fragment = nil
                            source?.user = nil
                            source?.password = nil
                            receive(Article(title:web.title ?? "网页摘录",text:text,source:source?.string ?? ""))
                            dismiss()
                        }
                    }
                }
            }
        }
    }
}
struct LibraryView:View {
    let choose:(Article)->Void
    @Environment(\.dismiss) var dismiss
    @State private var items:[Article] = []
    @State private var term = ""
    @State private var hits:[Hit] = []
    @State private var message = ""
    @State private var busy = false
    @State private var reader = false
    @State private var draft:Article?
    @State private var fromWeb:Article?
    @State private var loadFailed = false
    @State private var error = false
    func persist(_ values:[Article]) -> Bool {
        do {
            guard !loadFailed else { throw URLError(.cannotOpenFile) }
            try Article.store(values)
            items = values
            return true
        } catch { self.error = true; return false }
    }
    func request(_ hit:Hit? = nil) {
        let q = term.trimmingCharacters(in:.whitespacesAndNewlines)
        guard !busy,hit != nil || !q.isEmpty else { return }
        busy = true
        message = ""
        Task { @MainActor in
            defer { busy = false }
            do {
                if let hit { draft = try await Poetry.fetch(hit) }
                else {
                    hits = try await Poetry.search(q)
                    if hits.isEmpty { message = "未找到作品，请换关键词或使用网页选文。" }
                }
            } catch { message = "维基文库暂时无法读取。请重试，或改用古文岛网页选文。" }
        }
    }
    var body:some View {
        NavigationStack {
            List {
                Section("在线搜诗 · 维基文库") {
                    HStack {
                        TextField("篇名、作者或诗句",text:$term).onSubmit { request() }.textFieldStyle(.roundedBorder)
                        if busy { ProgressView() } else { Button("搜索") { request() }.buttonStyle(.borderless) }
                    }
                    Button("古文岛 · 网页选文",systemImage:"globe") { reader = true }
                    Button("粘贴或输入文章",systemImage:"doc.on.clipboard") { draft = Article(title:"",text:"",source:"") }
                    if !message.isEmpty { Text(message).foregroundStyle(seal) }
                }
                if !hits.isEmpty {
                    Section("点作品预览，可删去不练的段落与注释") {
                        ForEach(hits) { hit in
                            Button { request(hit) } label: {
                                VStack(alignment:.leading) {
                                    Text(hit.title)
                                    Text((hit.snippet ?? "").replacingOccurrences(of:"<[^>]+>",with:"",options:.regularExpression)).lineLimit(2).font(.caption).foregroundStyle(.secondary)
                                }
                            }.disabled(busy)
                        }
                    }
                }
                Section("已下载 · 离线练习") {
                    if items.isEmpty { Text("下载后可在这里重新打开").foregroundStyle(.secondary) }
                    ForEach(items) { item in
                        HStack {
                            Button { choose(item); dismiss() } label: {
                                VStack(alignment:.leading) {
                                    Text(item.title)
                                    Text("\(item.practice.count) 字 · "+String(item.practice.prefix(15))).font(.caption).foregroundStyle(.secondary)
                                }
                            }.buttonStyle(.borderless)
                            Spacer()
                            Button("摘录") { var copy = item; copy.id = UUID(); draft = copy }.buttonStyle(.borderless)
                        }
                    }.onDelete { offsets in
                        var copy = items
                        copy.remove(atOffsets:offsets)
                        _ = persist(copy)
                    }
                }
            }.navigationTitle("诗文书库").toolbar { Button("完成") { dismiss() } }
        }
        .task { do { items = try Article.load() } catch { loadFailed = true; self.error = true } }
        .sheet(isPresented:$reader,onDismiss:{ if let fromWeb { draft = fromWeb; self.fromWeb = nil } }) {
            Reader { fromWeb = $0 }
        }
        .sheet(item:$draft) { item in
            Editor(item:item) { value in
                if persist([value]+items.filter { $0.practice != value.practice }) {
                    choose(value)
                    draft = nil
                    dismiss()
                }
            }
        }
        .alert("书库读写失败，请检查存储空间",isPresented:$error) { Button("好") {} }
    }
}
struct Editor:View {
    @State var item:Article
    let save:(Article)->Void
    @Environment(\.dismiss) var dismiss
    var body:some View {
        NavigationStack {
            VStack(alignment:.leading,spacing:14) {
                TextField("字帖标题",text:$item.title).font(.title2)
                if let url = URL(string:item.source),url.scheme == "https" { Link("查看原文 · "+(url.host ?? ""),destination:url) }
                Text("编辑下方原文，只保留想练的段落。练习时跳过标点。").font(.callout).foregroundStyle(.secondary)
                TextEditor(text:$item.text).font(.custom(faces[5],size:23)).lineSpacing(7)
                HStack {
                    Button("转为简体") { item.text = item.text.applyingTransform(StringTransform("Traditional-Simplified"),reverse:false) ?? item.text }
                    Button("去异文") { item.text = item.text.replacingOccurrences(of:"一作“[^”]+”",with:"",options:.regularExpression) }
                    Spacer()
                    Text("\(item.practice.count) / 10000 字").foregroundStyle(item.practice.count > 10000 ? seal : .secondary)
                }
            }.padding().navigationTitle("预览字帖").navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement:.cancellationAction) { Button("取消") { dismiss() } }
                ToolbarItem(placement:.confirmationAction) {
                    Button("保存并练习") {
                        if item.title.isEmpty { item.title = String(item.practice.prefix(8)) }
                        save(item)
                    }.disabled(!(1...10000).contains(item.practice.count))
                }
            }
        }
    }
}

struct PDFShare:Identifiable { let id = UUID(); let url:URL }
struct PDFActivity:UIViewControllerRepresentable {
    let url:URL
    func makeUIViewController(context:Context)->UIActivityViewController {
        UIActivityViewController(activityItems:[url],applicationActivities:nil)
    }
    func updateUIViewController(_ v:UIActivityViewController,context:Context) {}
}
struct ScrollStyle:Equatable {
    let chars:[String]
    let id:String
    let grid:Int
    let face:Int
    let fade:Double
    var rows:Int { (chars.count+5)/6 }
    var height:CGFloat { CGFloat(rows)*100 }
    func paint(_ block:Int) {
        guard let c = UIGraphicsGetCurrentContext() else { return }
        let font = UIFont(name:faces[face],size:79) ?? .systemFont(ofSize:76)
        let color = UIColor(inks[0]).withAlphaComponent(fade)
        let attrs:[NSAttributedString.Key:Any] = [.font:font,.foregroundColor:color]
        for j in 0..<36 {
            let idx = block*36+j
            guard idx < rows*6 else { break }
            let box = CGRect(x:(j%6)*100,y:(j/6)*100,width:100,height:100)
            if grid != 2 {
                c.saveGState()
                c.setStrokeColor(UIColor(seal).withAlphaComponent(0.53).cgColor)
                c.setLineWidth(0.65)
                c.stroke(box.insetBy(dx:0.32,dy:0.32))
                c.translateBy(x:box.minX,y:box.minY)
                c.setStrokeColor(UIColor(seal).withAlphaComponent(0.28).cgColor)
                c.setLineDash(phase:0,lengths:[3,3])
                func rule(_ x:CGFloat,_ y:CGFloat,_ a:CGFloat,_ b:CGFloat) {
                    c.move(to:CGPoint(x:x,y:y)); c.addLine(to:CGPoint(x:a,y:b))
                }
                rule(50,0,50,100); rule(0,50,100,50)
                if grid == 0 { rule(0,0,100,100); rule(0,100,100,0) }
                c.strokePath()
                c.restoreGState()
            }
            if idx < chars.count && fade > 0 {
                let str = chars[idx] as NSString
                let size = str.size(withAttributes:attrs)
                str.draw(at:CGPoint(x:box.midX-size.width/2,y:box.midY-size.height/2),withAttributes:attrs)
            }
        }
    }
}
final class PaperBlock:UIView {
    var style:ScrollStyle?
    var number = 0
    let ink = Sheet()
    override func draw(_ rect:CGRect) { style?.paint(number) }
}
final class LongPaper:UIScrollView, UIScrollViewDelegate {
    let router = PencilRouter()
    var style:ScrollStyle?
    var blocks:[Int:PaperBlock] = [:]
    var configure:((Sheet)->Void)?
    var undoList:[Int] = []
    var redoList:[Int] = []
    var pending:Int?
    var lastJump = -1
    var progress:(Int)->Void = {_ in}
    var savedRow = -1
    var scale:CGFloat { max(0.01,bounds.width/600) }
    func update(_ spec:ScrollStyle,jump:Int,target:Int) {
        if style?.id != spec.id {
            blocks.values.forEach { $0.removeFromSuperview() }
            blocks.removeAll()
            undoList = []
            redoList = []
            lastJump = -1
        }
        if style != spec {
            style = spec
            for b in blocks.values { b.style = spec; b.setNeedsDisplay() }
        }
        if lastJump != jump { lastJump = jump; pending = target/6 }
        blocks.values.forEach { configure?($0.ink) }
        setNeedsLayout()
    }
    func reconcile() {
        guard let style, bounds.width > 0, bounds.height > 0 else { return }
        let start = max(0,Int(contentOffset.y/(600*scale))-1)
        let end = min((style.rows-1)/6,Int((contentOffset.y+bounds.height)/(600*scale))+1)
        guard start <= end else { return }
        for k in Array(blocks.keys) where !(start...end).contains(k) {
            blocks.removeValue(forKey:k)?.removeFromSuperview()
            undoList.removeAll { $0 == k }
            redoList.removeAll { $0 == k }
        }
        for number in start...end {
            let b:PaperBlock
            if let existing = blocks[number] { b = existing }
            else {
                b = PaperBlock()
                b.backgroundColor = UIColor(paper)
                b.style = style
                b.number = number
                b.clipsToBounds = true
                let s = b.ink
                s.continuous = true
                s.frame = CGRect(x:0,y:0,width:600,height:600)
                s.isOpaque = false
                s.backgroundColor = .clear
                s.isMultipleTouchEnabled = true
                s.connect()
                configure?(s)
                s.open(style.id+"-\(number)")
                s.onCommit = { [weak self] in self?.record(number) }
                b.addSubview(s)
                addSubview(b)
                blocks[number] = b
            }
            let h = min(600,style.height-CGFloat(number)*600)
            b.bounds = CGRect(x:0,y:0,width:600,height:h)
            b.transform = .init(scaleX:scale,y:scale)
            b.center = CGPoint(x:bounds.width/2,y:(CGFloat(number)*600+h/2)*scale)
        }
    }
    private var oldWidth:CGFloat = 0
    override func layoutSubviews() {
        super.layoutSubviews()
        guard let style, bounds.width > 0, bounds.height > 0 else { return }
        let size = CGSize(width:bounds.width,height:style.height*scale)
        let oldY = contentOffset.y
        if contentSize != size { contentSize = size }
        if let row = pending {
            pending = nil
            contentOffset.y = min(max(0,size.height-bounds.height),CGFloat(row)*100*scale)
        } else if oldWidth > 0 && oldWidth != bounds.width {
            contentOffset.y = min(max(0,size.height-bounds.height),max(0,oldY*bounds.width/oldWidth))
        }
        oldWidth = bounds.width
        reconcile()
    }
    func scrollViewDidScroll(_ scrollView:UIScrollView) { setNeedsLayout() }
    func scrollViewDidEndDecelerating(_ scrollView:UIScrollView) { report() }
    func scrollViewDidEndDragging(_ scrollView:UIScrollView,willDecelerate decelerate:Bool) { if !decelerate { report() } }
    func report() { progress(max(0,Int(contentOffset.y/(100*scale))*6)) }
    func record(_ k:Int) {
        undoList.append(k)
        if undoList.count > 80 { undoList.removeFirst() }
        redoList.removeAll()
    }
    func step(_ forward:Bool) {
        if forward,let n = redoList.popLast() { blocks[n]?.ink.redo(); undoList.append(n) }
        else if !forward,let n = undoList.popLast() { blocks[n]?.ink.undo(); redoList.append(n) }
    }
    func clearCurrent() {
        let n = max(0,Int(contentOffset.y/(600*scale)))
        blocks[n]?.ink.clearInk()
        record(n)
    }
    func pdf() -> URL? {
        guard let style else { return nil }
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("墨习-\(UUID().uuidString).pdf")
        let rect = CGRect(x:0,y:0,width:600,height:style.height)
        do {
            try UIGraphicsPDFRenderer(bounds:rect).writePDF(to:url) { renderer in
                renderer.beginPage()
                let c = renderer.cgContext
                c.setFillColor(UIColor(paper).cgColor)
                c.fill(rect)
                for i in 0...((style.rows-1)/6) {
                    autoreleasepool {
                        c.saveGState()
                        c.translateBy(x:0,y:CGFloat(i)*600)
                        style.paint(i)
                        let file = folder.appendingPathComponent(style.id+"-\(i).ink")
                        if let page = try? InkFiles.read(file), !page.marks.isEmpty {
                            c.clip(to:CGRect(x:0,y:0,width:600,height:600))
                            if !page.marks.contains(where:{ $0.erase || $0.profile?.graphite == true }) {
                                page.marks.forEach { $0.paint(c) }
                            } else {
                            let format = UIGraphicsImageRendererFormat()
                            format.scale = 2
                            let layer = UIGraphicsImageRenderer(size:CGSize(width:600,height:600),format:format).image { ctx in
                                page.marks.forEach { $0.paint(ctx.cgContext) }
                            }
                            layer.draw(at:.zero)
                            }
                        }
                        c.restoreGState()
                    }
                }
            }
            return url
        } catch { return nil }
    }
}
struct LongBoard:UIViewRepresentable {
    let scroll:LongPaper
    let spec:ScrollStyle
    let jump:Int
    let target:Int
    let only:Bool
    let setup:(Sheet)->Void
    func makeUIView(context:Context)->LongPaper {
        scroll.router.attach(scroll)
        scroll.delegate = scroll
        scroll.delaysContentTouches = false
        scroll.panGestureRecognizer.allowedTouchTypes = [NSNumber(value:UITouch.TouchType.direct.rawValue)]
        scroll.contentInsetAdjustmentBehavior = .never
        return scroll
    }
    func updateUIView(_ view:LongPaper,context:Context) {
        view.panGestureRecognizer.minimumNumberOfTouches = only ? 1 : 2
        view.configure = setup
        view.update(spec,jump:jump,target:target)
    }
}
