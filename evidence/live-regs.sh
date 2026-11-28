#!/system/bin/sh
for n in mblock-14-pstore mblock-16-framebuffer mblock-1-dramc-rk0 mblock-5-atf-reserved mblock-8-tee-secmem mblock-10-teei-reserved; do
 echo "--- $n"
 od -An -tx1 /sys/firmware/devicetree/base/reserved-memory/$n/reg 2>/dev/null
done
echo "=== FB base via debugfs ==="
cat /sys/kernel/debug/mtkfb/fb_base 2>/dev/null
grep -iE "FB.*base|fb.*pa|FRAMEBUFFER" /proc/iomem | head -20
echo "=== pstore size ==="
stat -c '%s' /sys/fs/pstore/console-ramoops-0
