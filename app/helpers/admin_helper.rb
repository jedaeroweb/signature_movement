module AdminHelper
  # 삭제하면 안에 있는 글까지 함께 지워지는 모델
  CASCADE_MODELS = %w[Bank ComplimentCategory FaqCategory ReportCategory].freeze

  def admin_delete_link(record, css: 'btn btn-sm btn-outline-danger')
    message = CASCADE_MODELS.include?(record.class.name) ? t(:delete_cascade_confirm) : t(:delete_confirm)

    link_to t(:link_delete), polymorphic_path([:admin, record]), method: :delete, data: { confirm: message }, class: css
  end

  def admin_edit_link(record, css: 'btn btn-sm btn-outline-secondary')
    link_to t(:link_edit), edit_polymorphic_path([:admin, record]), class: css
  end
end
