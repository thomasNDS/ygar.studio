# SEO helpers for the multilingual build (jekyll-multiple-languages-plugin runs one pass per language).
#
# 1. page.lastmod = { "<lang>" => ISO date } for sitemap.xml: the newest commit that touched the
#    page's source file or, in that language's _i18n file, one of the namespaces the page renders
#    ({% t ns.key %}, title_key, description_key). Needs full git history (deploy.yml: fetch-depth 0);
#    without git the sitemap simply carries no <lastmod>.
# 2. robots.txt and sitemap.xml are built once, at the root: the copies under /<lang>/ are dropped.

require "open3"

module YgarSeo
  ROOT_ONLY = %w[sitemap.xml robots.txt].freeze
  T_TAG = /\{%-?\s*t\s+([a-z_]+)\./.freeze

  @cache = {}

  class << self
    def git(source, *args)
      out, status = Open3.capture2("git", "-C", source, *args, err: File::NULL)
      status.success? ? out : ""
    rescue StandardError
      ""
    end

    # Commit time (epoch) of the last change to a file.
    def file_time(source, path)
      @cache[[:file, path]] ||= git(source, "log", "-1", "--format=%ct", "--", path).to_i
    end

    # { "namespace" => epoch of the newest line in it } for one _i18n file.
    def namespace_times(source, lang)
      @cache[[:i18n, lang]] ||= begin
        times = Hash.new(0)
        commit_time = 0
        namespace = nil
        git(source, "blame", "--line-porcelain", "--", "_i18n/#{lang}.yml").each_line do |line|
          if line.start_with?("committer-time ")
            commit_time = line.split[1].to_i
          elsif line.start_with?("\t")
            text = line[1..]
            namespace = Regexp.last_match(1) if text =~ /\A([a-z_]+):/
            times[namespace] = [times[namespace], commit_time].max if namespace
          end
        end
        times
      end
    end

    def namespaces(page)
      keys = page.content.to_s.scan(T_TAG).flatten
      %w[title_key description_key].each do |k|
        keys << page.data[k].to_s.split(".").first if page.data[k]
      end
      keys.uniq
    end
  end

  class Generator < Jekyll::Generator
    priority :low

    def generate(site)
      if site.config["lang"] != site.config["default_lang"]
        site.pages.reject! { |p| ROOT_ONLY.include?(p.name) }
      end

      site.pages.each do |page|
        next unless page.data["layout"] == "default"

        used = YgarSeo.namespaces(page)
        source_time = YgarSeo.file_time(site.source, page.relative_path)
        lastmod = {}
        site.config["languages"].each do |lang|
          by_namespace = YgarSeo.namespace_times(site.source, lang)
          newest = ([source_time] + used.map { |ns| by_namespace[ns] }).max
          lastmod[lang] = Time.at(newest).utc.strftime("%Y-%m-%d") if newest.positive?
        end
        page.data["lastmod"] = lastmod
      end
    end
  end
end
