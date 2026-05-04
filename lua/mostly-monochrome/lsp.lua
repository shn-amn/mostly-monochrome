local lush = require('lush')

return function(_, basic)
  return lush(function(injected_functions)
    ---@diagnostic disable: undefined-global
    local sym = injected_functions.sym
    return {
      sym '@markup' { basic.Normal },
      sym '@punctuation.bracket' { basic.Delimiter },
      sym '@variable' { basic.Identifier },
      sym '@function.call' { basic.Function },
      sym '@function.method' { basic.Function },

      sym '@property.json' { basic.Statement },
      sym '@conceal.json' { basic.Delimiter },

      sym '@number.float.python' { basic.Number },

      sym '@type.definition.go' { basic.Type, gui = 'bold' },
      sym '@function.go' { basic.Function, gui = 'bold, italic' },
      sym '@function.call.go' { basic.Function, gui = 'italic' },
      sym '@function.method.go' { basic.Function, gui = 'bold, italic' },
      sym '@function.method.call.go' { basic.Function, gui = 'italic' },

      sym '@string.kitty' { basic.Comment },

      sym '@string.special.symbol.elixir' { basic.String, gui = 'bold' }
    }
    ---@diagnostic enable: undefined-global
  end)
end
