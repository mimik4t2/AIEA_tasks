% Facts: runs(Server, Service)
runs(server1, ssh).
runs(server1, https).
runs(server2, ftp).
runs(server3, telnet).
runs(server3, ssh).
runs(server4, http).
runs(server4, ssh).

% Facts: insecure(Service) - services that send data unencrypted
insecure(ftp).
insecure(telnet).
insecure(http).

% Rule: a server is at risk if it runs an insecure service
at_risk(Server) :- runs(Server, Service), insecure(Service).