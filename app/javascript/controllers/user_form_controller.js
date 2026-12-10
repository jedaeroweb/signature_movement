import { Controller } from "@hotwired/stimulus"

const MAX_PHOTO_MB = 5 // UserPictureUploader의 제한과 같게

// Connects to data-controller="user-form"
export default class extends Controller {
    static targets = ["photo", "url"]

    // 너무 큰 사진은 고르는 즉시 알리고 비운다 (미리보기보다 먼저 실행되도록 capture로 연결)
    checkPhoto(event) {
        if (!this.photoTargets.includes(event.target)) return

        const photo = event.target.files[0]
        if (photo && photo.size > MAX_PHOTO_MB * 1024 * 1024) {
            event.target.value = ""
            event.stopPropagation()
            alert(`첨부 이미지 파일은 ${MAX_PHOTO_MB}MB 이하여야 합니다.`)
        }
    }

    focusUrl() {
        if (this.urlTarget.value.trim() === "") this.urlTarget.value = "https://"
    }

    // 주소를 적지 않고 지나가면 비워서 잘못된 주소로 막히지 않게 한다
    blurUrl() {
        if (/^https?:\/\/$/.test(this.urlTarget.value.trim())) this.urlTarget.value = ""
    }
}
