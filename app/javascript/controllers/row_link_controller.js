// controllers/row_link_controller.js
// 관리자 목록: 줄의 빈 곳을 눌러도 상세로 이동한다. 스위치와 수정/삭제 칸은 제외한다.
import { Controller } from "@hotwired/stimulus"
import { Turbo } from "@hotwired/turbo-rails"

export default class extends Controller {
  static values = { url: String }

  visit(event) {
    if (event.target.closest("a, button, input, label, .col-enable, .col-manage")) return
    // 글자를 드래그해서 선택하는 중이면 이동하지 않는다
    if (window.getSelection().toString()) return

    if (event.ctrlKey || event.metaKey) {
      window.open(this.urlValue, "_blank", "noopener")
    } else {
      Turbo.visit(this.urlValue)
    }
  }
}
