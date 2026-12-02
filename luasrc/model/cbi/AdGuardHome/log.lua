local fs=require"nixio.fs"
local uci=require"luci.model.uci".cursor()
local f,t
f=SimpleForm("logview", "AdGuard Home")
f.description = translate("Free and open source, powerful network-wide ads & trackers blocking DNS server.")
f.reset = false
f.submit = false
t=f:field(TextValue,"conf")
t.rmempty=true
t.rows=20
t.template="AdGuardHome/log"
t.readonly="readonly"
local logfile=uci:get("AdGuardHome","AdGuardHome","logfile") or ""
t.timereplace=(logfile~="syslog" and logfile~="" )
t.pollcheck=logfile~=""
fs.writefile("/var/run/lucilogpos","0")
-- 页首与基础设置页一致：AdGuard Home 标题、服务状态卡、标签卡
-- field() 会复用第一个 SimpleSection，所以状态卡单独建好后再挪到最前
local st = f:section(SimpleSection)
st.template = "AdGuardHome/AdGuardHome_status"
st.agh_tab = "log"
table.insert(f.children, 1, table.remove(f.children))
return f
