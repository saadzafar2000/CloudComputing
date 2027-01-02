#!/bin/bash
# Prepares a Pi for k3s: own name -> cluster address, memory cgroup on
# Needs the list of cluster names in /home/group3/cluster-hosts
set -e
n=$(hostname)
list=/home/group3/cluster-hosts
tmpl=/etc/cloud/templates/hosts.debian.tmpl
cmd=/boot/firmware/cmdline.txt
grep -qE "^10\.0\.0\.[0-9]+[[:space:]]+$n([[:space:]]|\$)" $list || { echo "$n: not in $list, stopping"; exit 1; }
for f in /etc/hosts $tmpl $cmd; do [ -e $f.bak ] || cp $f $f.bak; done

# cloud-init rebuilds /etc/hosts from the template at every boot, so change both
for f in $tmpl /etc/hosts; do
  sed -i '/^127\.0\.1\.1/d' $f
  grep -qE '^10\.0\.0\.' $f || grep -E '^10\.0\.0\.' $list >> $f
done

# memory cgroup for k3s
grep -q cgroup_enable=memory $cmd || sed -i '1s/$/ cgroup_enable=memory cgroup_memory=1/' $cmd

echo "name:    $(getent ahostsv4 $n | head -1)"
echo "cmdline: $(grep -o 'cgroup_.*' $cmd)"
