# Everything site-specific lives here. Nothing in salt/ should need editing
# to stand up another instance.
#
# Secrets (site_password) live in pillar/secrets.sls, which is gitignored.
# Copy pillar/secrets.sls.example to get started.

name: 'dashboard-preview'
user: 'dashboard'

frontend_url: 'https://github.com/iati/dashboard-frontend'
frontend_branch: 'main'
frontend_codedir: '/home/dashboard/dashboard-frontend/'

servername: 'preview-dashboard.iatistandard.org'
serveraliases: []

# 'force' redirects http to https and obtains a certificate.
# Use 'no' for a host with no public DNS yet - nginx then listens on 80 only.
https: 'force'

# Who Let's Encrypt emails about expiry.
letsencrypt_email: 'code@iatistandard.org'

# Port the Nuxt server listens on behind nginx. Only needs changing if
# something else on the host already uses it.
pm2_port: '3000'

# CI pins Node 24 and the repository has no .nvmrc, so nothing in the app
# declares this. Keep it in step with .github/workflows/.
node_version: '24'

##################################################################### App config
# These become NUXT_PUBLIC_* environment variables for the Node server, which
# Nuxt reads into runtimeConfig.public at runtime. Injecting them here rather
# than editing nuxt.config.ts keeps the deployed checkout identical to the
# repository.

dashboard_base: 'https://dev2-dashboard.iatistandard.org'

# Adjusted figures laid over the Dashboard's own. nginx relays
# adjusted_upstream at /adjustments/ on this site, so browsers only need to
# reach this site, not GitHub. adjusted_base points the app at the relay.
adjusted_upstream: 'https://emergentally.github.io/iati-dashboard-adjustments'
adjusted_base: 'https://preview-dashboard.iatistandard.org/adjustments'

# Register Your Data.
ryd_base: 'https://api.registeryourdata.iatistandard.org'

# Asgardeo sign-in. The app derives its redirect URL from its own origin, and
# Asgardeo matches it exactly - so https://dashboard-preview.iatistandard.org/
# must be registered against this client, and the same origin allowlisted by
# Register Your Data, or sign-in fails with invalid_callback.
auth_client_id: 'nXxAqpsEf4sucq12XfjXWwUWYzMa'
auth_base_url: 'https://api.eu.asgardeo.io/t/iati'
auth_scope: 'openid profile ryd ryd:reporting_org'

# NB: NUXT_APP_BASE_URL is deliberately NOT set. CI sets it to
# /dashboard-frontend/ because GitHub Pages serves a project site under a
# path. On a domain root it must stay unset or every asset 404s.
