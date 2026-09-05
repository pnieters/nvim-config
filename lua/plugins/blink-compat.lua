return {
    -- add blink.compat
    {
        'saghen/blink.compat',
        -- use v2.* for blink.cmp v1.*
        version = '2.*',
        -- lazy.nvim will automatically load the plugin when it's required by blink.cmp
        lazy = true,
        -- make sure to set opts so that lazy.nvim calls blink.compat's setup
        opts = {},
    },

    {
        'saghen/blink.cmp',
        -- version lives in blink.lua; declaring it twice for one plugin makes
        -- the effective value depend on lazy's spec merge order.
        dependencies = {
            -- add source
            { 'dmitmel/cmp-digraphs' },
        },
        -- Must be under `opts`. A top-level `sources` is not a lazy.nvim spec
        -- field, so lazy silently drops it and the provider never registers.
        opts = {
            sources = {
                -- remember to enable your providers here
                default = { 'lsp', 'path', 'snippets', 'buffer', 'digraphs' },
                providers = {
                    -- create provider
                    digraphs = {
                        -- IMPORTANT: use the same name as you would for nvim-cmp
                        name = 'digraphs',
                        module = 'blink.compat.source',

                        -- all blink.cmp source config options work as normal:
                        score_offset = -3,

                        -- this table is passed directly to the proxied completion source
                        -- as the `option` field in nvim-cmp's source config
                        --
                        -- this is NOT the same as the opts in a plugin's lazy.nvim spec
                        opts = {
                            -- this is an option from cmp-digraphs
                            cache_digraphs_on_start = true,

                            -- If you'd like to use a `name` that does not exactly match nvim-cmp,
                            -- set `cmp_name` to the name you would use for nvim-cmp, for instance:
                            -- cmp_name = "digraphs"
                            -- then, you can set the source's `name` to whatever you like.
                        },
                    },
                },
            },
        },
    },
}
