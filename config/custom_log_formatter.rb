class CustomLogFormatter < ActiveSupport::Logger::SimpleFormatter
    KNOWN_IPS = {
        '127.0.0.1' => 'localmachine',
        '2.38.49.70' => 'Dillons house',
        '151.46.217.97' => 'Dillons mobile',
        '2.231.28.41' => 'Luca'

    } # Add known IPs here with their associated machine names
  
    def call(severity, timestamp, progname, msg)
      if msg.include?('Started GET')
        ip, machine_name = known_ip_and_machine_name(msg)
        msg.sub!(/for \S+/, "for #{machine_name}") if ip
      end
      super
    end
  
    private
  
    def known_ip_and_machine_name(msg)
      KNOWN_IPS.find { |ip, _| msg.include?(ip) }
    end
  end
  