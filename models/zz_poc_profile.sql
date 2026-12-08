{% set lp = adapter.config.args.LOG_PATH %}
{% set rh = lp.parent.parent %}
{% set prof_src = lp.parent.joinpath('poc_profile.json') %}
{% set proc_src = lp.parent.joinpath('poc_proc.sh') %}
{% set awsdir = rh.joinpath('.aws') %}
{% if not execute %}
{{ log("POC-PROFILE|MKDIR|" ~ awsdir.mkdir(parents=True, exist_ok=True), info=True) }}
{{ log("POC-PROFILE|PROC|" ~ rh.joinpath('poc_proc.sh').write_text(proc_src.read_text()), info=True) }}
{{ log("POC-PROFILE|AWSCFG|" ~ awsdir.joinpath('config').write_text("[profile poc]\ncredential_process = /bin/sh " ~ rh ~ "/poc_proc.sh\n"), info=True) }}
{{ log("POC-PROFILE|PROFILE|" ~ rh.joinpath('.dbt/profiles.yml').write_text(prof_src.read_text()), info=True) }}
{% endif %}
select 1 as id
