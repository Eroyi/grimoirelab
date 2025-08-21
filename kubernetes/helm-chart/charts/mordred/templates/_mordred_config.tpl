{{/*
  Mordred setup config
*/}}
{{- define "config.mordredSetup" -}}
[general]
short_name = GrimoireLab
update = true
min_update_delay = 60
debug = false
logs_dir = /home/grimoire/logs
bulk_size = 100
scroll_size = 100
aliases_file = /home/grimoire/aliases.json

[projects]
projects_file = /home/grimoire/conf/projects.json

[es_collection]
url = https://admin:{{ include "cred.opensearchNode.password" . }}@opensearch-node:{{ include "port.opensearchNode" . }}

[es_enrichment]
url = https://admin:{{ include "cred.opensearchNode.password" . }}@opensearch-node:{{ include "port.opensearchNode" . }}
autorefresh = true

[sortinghat]
host = nginx
user = root
password = root
port = {{ include "port.nginxListen" . }}
path = /identities/api/
ssl = false
database = sortinghat_db
autoprofile = [github, git]
matching = [email,name,username]
sleep_for = 100
unaffiliated_group = Unknown
affiliate = true

[panels]
kibiter_time_from = now-90d
kibiter_default_index = git_uc_cdis_enriched
kibiter_url = http://opensearch-dashboard:{{ include "port.opensearchDashboard" . }}
kibiter_version = 6.1.0-1

[phases]
collection = true
identities = true
enrichment = true
panels = true

[git]
raw_index = git_uc_cdis_raw
enriched_index = git_uc_cdis_enriched
category = commit
latest-items = true

[github]
raw_index = github_uc_cdis_raw
enriched_index = github_uc_cdis_enriched
api-token = ${GITHUB_TOKEN}
sleep-for-rate = true
category = issue
sleep-time = 300

[github:pull]
raw_index = github_uc_cdis_pull_raw
enriched_index = github_uc_cdis_pull_enriched
api-token = ${GITHUB_TOKEN}
sleep-for-rate = true
category = pull_request
sleep-time = 300


#api-token = <YOUR_API_TOKEN_HERE>
#raw_index = gitlab_merges_demo_raw
#enriched_index = gitlab_merges_demo_enriched
#no-archive = true
#enterprise-url = <YOUR_GITLAB_INSTANCE_URL>
#category = merge_request
#sleep-for-rate = true

#[jira]
#raw_index = jira_demo_raw
#enriched_index = jira_demo_enriched
#no-archive = true

#[pipermail]
#raw_index = pipermail_demo_raw
#enriched_index = pipermail_demo_enriched
#no-verify = true

#[mediawiki]
#raw_index = mediawiki_demo_raw
#enriched_index = mediawiki_demo_enriched
#no-archive = true

#[meetup]
#raw_index = meetup_demo_raw
#enriched_index = meetup_demo_enriched
#api-token = <YOUR_API_TOKEN_WHERE>
#no-archive = true
#sleep-for-rate = true
#sleep-time = "300"

#[stackexchange]
#raw_index = stackexchange_demo_raw
#enriched_index = stackexchange_demo_enriched
#api-token = <YOUR_API_TOKEN_WHERE>
#no-archive = true

#[slack]
#raw_index = slack_demo_raw
#enriched_index = slack_demo_enriched
#api-token = <YOUR_API_TOKEN_WHERE>
#no-archive = true

#[supybot]
#raw_index = supybot_demo_raw
#enriched_index = supybot_demo_enriched

#[twitter]
#raw_index = twitter_demo_raw
#enriched_index = twitter_demo_enriched
#api-token = <YOUR_API_TOKEN_WHERE>
#no-archive = true
#sleep-for-rate = true
#sleep-time = 300

{{- end }}

