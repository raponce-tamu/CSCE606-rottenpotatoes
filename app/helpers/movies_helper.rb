module MoviesHelper
  def sort_link(column, label = nil)
    label ||= column.titleize
    current = (column == @sort)
    if current && @dir == "asc"
      next_dir = "desc"
    else
      next_dir = "asc"
    end

    if current
      if @dir == "asc"
        arrow = " ↑"
      else
        arrow = " ↓"
      end
    else
      arrow = ""
    end

    link_to("#{label}#{arrow}".html_safe, movies_path(sort: column, dir: next_dir))
  end

  def sort_classes(column)
    return "" unless column == @sort
    "sorted #{@dir}"
  end
end
