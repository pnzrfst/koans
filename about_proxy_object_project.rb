class Proxy
  attr_reader  :messages

  def initialize(target_object)
    @object = target_object
    @messages = []
  end

  def called?(method_name)
    @messages.include?(method_name)
  end

  def number_of_times_called(method_name)
    @messages.count(method_name)
  end

  def method_missing(method_name, *args, &block)
    @messages << method_name

    begin
      @object.__send__(method_name, *args, &block)
    rescue NoMethodError
      raise NoMethodError, "undefined method `#{method_name}' for #{@object}:#{@object.class}"
    end
  end

  def respond_to_missing?(method_name, include_private = false)
    @object.respond_to?(method_name, include_private)
  end
end