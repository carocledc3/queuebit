module PagesHelper
  def direction
    params[:direction] == "asc" ? "desc" : "asc"
  end

  def filter_arrow(column)
    if params[:column] == column
      params[:direction] == "asc" ? "arrow_upward" : "arrow_downward"
    else
      "check_box_outline_blank"
    end
  end

  def approved_toggle
    if params[:filter_value].in? [ true, "true" ]
      false
    else
      true
    end
  end

  def approved_checkbox
    (params[:filter_value].in? [ true, "true" ]) ? "check_box" : "check_box_outline_blank"
  end
end
