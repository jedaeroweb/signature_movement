import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
    static targets = ["button", "count", "icon"]
    static values = { url: String }

    async vote() {
        // 이미 투표했는지 확인
        if (this.iconTarget.classList.contains('already-vote')) {
            alert('이미 투표하셨습니다.')
            return
        }

        this.buttonTarget.disabled = true

        try {
            const response = await fetch(this.urlValue, {
                method: 'PUT',
                headers: {
                    'Accept': 'application/json',
                    'X-CSRF-Token': document.querySelector('meta[name="csrf-token"]')?.content
                },
                credentials: 'same-origin',
                redirect: 'manual'
            })

            // 그 사이 로그아웃된 경우 서버가 로그인 화면으로 돌려보낸다
            if (response.type === 'opaqueredirect') {
                alert('로그인 후에 사용 가능합니다.')
                return
            }
            if (!response.ok) throw new Error(`HTTP ${response.status}`)

            const data = await response.json()
            this.iconTarget.classList.add('already-vote')
            this.buttonTarget.setAttribute('aria-pressed', 'true')
            this.countTarget.textContent = data.vote_up
        } catch (error) {
            console.error('투표 처리 중 오류가 발생했습니다:', error)
            alert('처리하지 못했습니다. 다시 시도해 주세요.')
        } finally {
            this.buttonTarget.disabled = false
        }
    }
}
