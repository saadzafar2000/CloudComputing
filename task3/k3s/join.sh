join(){ h=$1
 ssh -n $h mkdir -p k3s && scp -q ~/k3s/k3s-arm64 ~/k3s/install.sh ~/k3s/install-agent.sh $h:k3s/ || { echo "$h COPY FAILED"; return 1; }
 printf '%s\n%s\n' "$PW" "$TK" | ssh $h "sudo -S -p '' bash /home/group3/k3s/install-agent.sh" >/tmp/join-$h.log 2>&1 || { echo "$h JOIN FAILED"; tail -8 /tmp/join-$h.log; return 1; }
 kubectl wait --for=condition=Ready node/$h --timeout=240s >/dev/null 2>&1 || { sleep 20; kubectl wait --for=condition=Ready node/$h --timeout=200s >/dev/null 2>&1; } || { echo "$h NOT READY"; return 1; }
 kubectl label node $h node-role.kubernetes.io/worker=true --overwrite >/dev/null
 echo "$h Ready, $(ssh -n $h "free -m | awk '/Mem/{print \$7}'") MB available, $(ssh -n $h 'ping -c1 -W3 deb.debian.org >/dev/null && echo internet ok || echo NO INTERNET'), token in log: $(grep -c "$TK" /tmp/join-$h.log)"; }
