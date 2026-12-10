module ApplicationHelper
  def flagToString(flag,no_html=false)
    if no_html
      if flag
        return t(:flag_true)
      else
        return t(:flag_false)
      end
    else
      if flag
        return '<span class="flag_true">'+t(:flag_true)+'</span>'
      else
        return '<span class="flag_false">'+t(:flag_false)+'</span>'
      end
    end
  end

  def actionNameChange(action_name)
    case action_name
    when 'index'
      return t(:action_index)
    when 'new'
      return t(:action_new)
    when 'edit'
      return t(:action_edit)
    when 'show'
      return t(:action_show)
    else
    end
  end

  def manage_width(model)
    if can?(:delete, model) && can?(:update, model)
      return 'style="width:180px;"'
    else
      return 'style="width:90px"'
    end
  end

  def get_dt_format(date)
    return I18n.l date.to_date
  end

  # 태그 없이 저장된 예전 글은 에디터가 줄바꿈을 지우므로 <br>로 바꿔서 넘긴다
  def editor_content(content)
    html = content&.body&.to_html.to_s
    html.match?(/<[a-z]/i) ? html : html.gsub(/\r?\n/, '<br>')
  end

  # 태그 없이 저장된 예전 글은 줄바꿈을 살리고, 에디터로 쓴 글은 그대로 출력
  def rich_content(content)
    html = content.respond_to?(:body) ? content.body&.to_html.to_s : content.to_s
    return content.to_s if content.respond_to?(:body) && html.match?(/<[a-z]/i)

    simple_format(html)
  end

  # 탈퇴한 회원의 글은 작성자 레코드가 없다
  def author_name(record)
    record.user&.name || '탈퇴한 회원'
  end

  # 피해신고, 칭찬 제목 위에 보여줄 분류 이름
  def post_tags(record)
    categories = case record
                 when Compliment then [record.bank, record.compliment_category]
                 when Report then [record.report_category]
                 else []
                 end
    categories.compact.map(&:title)
  end
end
