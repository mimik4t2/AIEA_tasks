import janus_swi as janus

janus.consult("../kb/kb.pl")

result = janus.query_once("at_risk(server1)")
print("Is server1 at risk?", result["truth"])

print("At risk servers:")
for answer in janus.query("at_risk(Server)"):
    print(answer["Server"])