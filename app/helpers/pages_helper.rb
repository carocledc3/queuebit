module PagesHelper
  def direction
    if params[:direction] == "asc"
      "desc"
    elsif params[:direction] == "desc"
      nil
    else
      "asc"
    end
  end

  def filter_arrow(column)
    if params[:column] == column
      if params[:direction] == "asc"
        "arrow_upward"
      elsif params[:direction] == "desc"
        "arrow_downward"
      else
        "check_indeterminate_small"
      end
    else
      "check_indeterminate_small"
    end
  end

  def approved_toggle
    if params[:filter_value].in? [ true, "true" ]
      false
    elsif params[:filter_value].in? [ false, "false" ]
      [ true, false ]
    else
      true
    end
  end

  def approved_checkbox
    if params[:filter_value].in? [ true, "true" ]
      "check"
    elsif params[:filter_value].in? [ false, "false" ]
      "close"
    else
      "check_indeterminate_small"
    end
  end
end
