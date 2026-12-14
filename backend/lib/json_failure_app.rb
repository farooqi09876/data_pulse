class JsonFailureApp < Devise::FailureApp
  def respond
    code = warden_message == :invalid ? :invalid : :unauthenticated

    self.status = :unauthorized
    self.content_type = "application/json"
    self.response_body = {
      error: { code: code, message: i18n_message(code), details: {} }
    }.to_json
  end
end
