# register wt completion after compinit (shell integration is in .zprofile)
(( $+functions[_wt_lazy_complete] )) && compdef _wt_lazy_complete wt
