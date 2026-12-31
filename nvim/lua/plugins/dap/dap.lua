local create_node_configuration = function()
   local dap = require('dap')

   dap.adapters['pwa-node'] = {
      type = 'server',
      host = 'localhost',
      port = '${port}',
      executable = {
         command = 'js-debug',
         args = { '${port}' },
      },
   }

   local node = {
      type = 'pwa-node',
      sourceMaps = true,
      skipFiles = { '<node_internals>/**', '**/node_modules/**' },
   }
   local node_attach = vim.tbl_extend('error', node, {
      name = 'Attach to process',
      request = 'attach',
      processId = require('dap.utils').pick_process,
   })
   local node_launch = vim.tbl_extend('error', node, {
      name = 'Launch',
      request = 'launch',
      cwd = '${workspaceFolder}',
      console = 'integratedTerminal',
   })

   dap.configurations.javascript = {
      vim.tbl_extend('error', node_launch, {
         program = '${file}',
      }),
      node_attach,
   }

   dap.configurations.typescript = {
      vim.tbl_extend('error', node_launch, {
         runtimeArgs = { '-r', 'ts-node/register' },
         runtimeExecutable = 'node',
         program = '${file}',
      }),
      node_attach,
   }
end

return {
   'mfussenegger/nvim-dap',
   keys = {
      {
         '<F5>',
         function()
            require('dap').continue()
         end,
         desc = 'DAP - Continue',
      },
      {
         '<F10>',
         function()
            require('dap').step_over()
         end,
         desc = 'DAP - Step Over',
      },
      {
         '<F11>',
         function()
            require('dap').step_into()
         end,
         desc = 'DAP - Step Into',
      },
      {
         '<Leader>db',
         function()
            require('dap').toggle_breakpoint()
         end,
         desc = 'DAP - Toggle Breakpoint',
      },
      {
         '<Leader>dB',
         function()
            require('dap').set_breakpoint(vim.fn.input('Condition: '))
         end,
         desc = 'DAP - Conditional Breakpoint',
      },
      {
         '<Leader>dq',
         function()
            require('dap').terminate()
         end,
         desc = 'DAP - Terminate Session',
      },
      {
         '<Leader>de',
         function()
            require('dap').set_exception_breakpoints({ 'all' })
         end,
         desc = 'DAP - Enable break on exception',
      },
      {
         '<Leader>dd',
         function()
            require('dap').set_exception_breakpoints({})
         end,
         desc = 'DAP - Disable break on exception',
      },
   },
   init = function()
      vim.fn.sign_define('DapBreakpoint', { text = '', texthl = 'Error', linehl = '', numhl = '' })
      vim.fn.sign_define('DapBreakpointCondition', { text = '', texthl = 'Error', linehl = '', numhl = '' })
      vim.fn.sign_define('DapBreakpointRejected', { text = '', texthl = 'Error', linehl = '', numhl = '' })
   end,
   config = function()
      create_node_configuration()
   end,
}
