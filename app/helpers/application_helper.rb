module ApplicationHelper
  def linkify(text)
    return "" if text.blank?

    sanitized = ERB::Util.html_escape(text)

    sanitized.gsub(
      URI::DEFAULT_PARSER.make_regexp(%w[http https])
    ) do |url|
      link_to(
        url,
        url,
        target: "_blank",
        rel: "noopener noreferrer",
        data: { turbo: false },
        class: "text-cyan-300 underline hover:text-white transition"
      )
    end.html_safe
  end
end
