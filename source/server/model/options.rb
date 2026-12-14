module Options

  # Every kata option, its possible values, and its default.
  # The single source of truth for option names, values and defaults.
  # rag_scheme names the colours of the red/amber/green traffic-lights.
  # 2020 is more luminous, its red and green matching other tools.
  # 2026 is more muted, its amber and green distinct for colour-blind users.
  OPTIONS = {
    'theme'        => { values: %w( dark light ), default: 'light' },
    'colour'       => { values: %w( on off ),     default: 'on'    },
    'predict'      => { values: %w( on off ),     default: 'off'   },
    'revert_red'   => { values: %w( on off ),     default: 'off'   },
    'revert_amber' => { values: %w( on off ),     default: 'off'   },
    'revert_green' => { values: %w( on off ),     default: 'off'   },
    'rag_scheme'   => { values: %w( 2020 2026 ),  default: '2020'  },
  }.freeze

  def option_get(id, name)
    fail_unless_known_option(name)
    filename = kata_id_path(id, name)
    result = disk.run(disk.file_read_command(filename))
    if result
      result.lines.last
    else
      default_options[name]
    end
  end

  # Returns a new hash of every option name mapped to its default value.
  def default_options
    OPTIONS.transform_values { |option| option[:default] }
  end

  # Raises unless name is one of the OPTIONS.
  def fail_unless_known_option(name)
    unless OPTIONS.key?(name)
      fail "Unknown option #{name}"
    end
  end

  # Raises unless value is one of the possible values of the option called name.
  def fail_unless_possible_value(name, value)
    possibles = OPTIONS[name][:values]
    unless possibles.include?(value)
      fail "Cannot set #{name} to #{value}, only to one of #{possibles}"
    end
  end

end
