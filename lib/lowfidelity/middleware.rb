module Lowfidelity
  class Middleware
    INJECT_RE = %r{</body>}i

    def initialize(app)
      @app = app
    end

    def call(env)
      status, headers, body = @app.call(env)
      return [status, headers, body] unless inject?(env, status, headers)

      html = +""
      body.each { |chunk| html << chunk.to_s }
      body.close if body.respond_to?(:close)

      if html.match?(INJECT_RE)
        html = html.sub(INJECT_RE, Payload.html + "</body>")
        headers = headers.dup
        headers["Content-Length"] = html.bytesize.to_s
      end

      [status, headers, [html]]
    end

    private

    def inject?(env, status, headers)
      return false unless Lowfidelity.configuration.enabled?
      return false unless status == 200
      content_type = headers["Content-Type"] || headers["content-type"]
      return false unless content_type&.include?("text/html")
      content_encoding = headers["Content-Encoding"] || headers["content-encoding"]
      return false if content_encoding && !content_encoding.empty?
      return false if env["HTTP_TURBO_FRAME"]
      accept = env["HTTP_ACCEPT"].to_s
      return false if accept.include?("turbo-stream")
      Lowfidelity.configuration.path_allowed?(env["PATH_INFO"] || "/")
    end
  end
end
