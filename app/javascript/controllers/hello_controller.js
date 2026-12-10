import { Controller } from "@hotwired/stimulus"
import { Fancybox } from "@fancyapps/ui"

export default class extends Controller {
    connect() {
        // Turbo가 body를 바꾸면 이전 body에 걸린 클릭 연결이 사라지므로 지우고 새로 건다
        Fancybox.destroy()
        Fancybox.bind('[data-fancybox="gallery"]', {})
    }
    disconnect() {
        // 컨트롤러가 해제될 때 Fancybox 인스턴스도 정리
        Fancybox.close()
        Fancybox.destroy()
    }
}

