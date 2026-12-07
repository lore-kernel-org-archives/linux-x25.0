Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.26
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649761;
	b=sIvsVejh62pNpseTFOgwABGOuyDhRzPr+gGPUET89jz6c0qMHTpz3s4RqZ8XofLPEL4j
	 /kFm5FPnuenmg4OZbWstMzDdb9bjemRIOmwo4c1ZUMrX3cu3wrfltf5fQlimcO8AnLimr
	 Uqd1l3SE4RrrJwR9Bzm9cL/TfsMNbGldf6ImtPc6E8ykFpSfgVopnIpgXFXVWqY5JPrq0
	 1nl2wIim/kKhW7xXRJ6znkzcry40MjlJQkyzps45JosZBbU1OTzaMuw8xxmMt3GY7j6L+
	 nh/VZSRvF54I1FlcoKkyIVM725ca78Q/xEuZm0wDKxZrz3vOVnzLTNjZZ/LBrh0uCpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649761;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8OLzaFakT2frlYaSPH56D9yHx2nmB0+P4nx8aYpijWw=;
	b=XHr/3t54cag/69aBKQWgYxQVN1f97EyrmvLHCdNUQH6oBcZZzsjZWDKfCgIVmYYBmk8F
	 18XQGUEGuWs3nqvWbhN5TwRv66TBfuVZuUR/lLEoKErkuWsqGeO19DYRqoBfTbyBoEsos
	 QO2Nz7V9izxnV2xHkKkiozNdUAdupGvNEy4SbEgg34YAyZKPJ3nF5wRPLbdllC+MjJW7q
	 Nm00WAHkb6Li2WHqlHqBgvTwWdOG5OrhuQUmiTkB8QC74/5xFoJ/EsRPWid+Tmal6enQV
	 /adwUijebsVj1YRLx4L17TVllPqMAqBlDcQ6rPR29lpztqIWhL9twU73Bq0kzqQ9G4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=QLcOyWxC;
	arc=none smtp.remote-ip=79.135.106.26
Received: from mail-10626.protonmail.ch (mail-10626.protonmail.ch [79.135.106.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9CE606A682
	for <linux-x25@vger.kernel.org>; Mon,  7 Dec 2026 13:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B9CE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=QLcOyWxC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1796649755; x=1796908955;
	bh=8OLzaFakT2frlYaSPH56D9yHx2nmB0+P4nx8aYpijWw=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=QLcOyWxC0OKUFIlBKjpvMCAJS1ZyGhC4fqoPJ60FLCbnUHck6XX/odhx9JqNP55q8
	 GPZuJwNdjqGax92SrkzI5Ez040POhLLNKFn8Ajt+Zyzby+TnqWvrEkR7klXJ4eRnaH
	 lXnCmHzKMRCKuFij1rH33XzlHGVnGchr8jg2hyG80EhMvpdHHllJbN/X1ICrWEVGcG
	 slXNWPqxf2kynC4mVWfcJOZ2KvkkXCoYpI91QKdhqOu7wRtW6IBzz7CkZmOGK8+qWr
	 kx7Xu43d7Xvco5TXqVhFnRQIr5xBnVUwWwi4lfxgMv9LAAJn+0c9e3vLQnEnhHNrD6
	 Y+LGXzGdOmjUg==
Date: Mon, 07 Dec 2026 13:22:27 +0000
To: Martin Schiller <ms@dev.tdt.de>
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: "David S.Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, linux-x25@vger.kernel.org, netdev@vger.kernel.org
Subject: [PATCH net] net: x25: serialize route updates with device teardown
Message-ID: <179664974081.59020.2605713911817216042@jaeyeong.cc>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: aff49fac4bd5344b7305049e9d3b2fccb2e67982
X-Mailing-List: linux-x25@vger.kernel.org
List-Id: <linux-x25.vger.kernel.org>
List-Post: <mailto:linux-x25@vger.kernel.org>
List-Help: <mailto:linux-x25+help@vger.kernel.org>
List-Subscribe: <mailto:linux-x25+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-x25+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-x25+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

X.25 routes keep a net_device pointer without holding a device
reference.  They are removed on NETDEV_DOWN, but x25_route_ioctl() checks
IFF_UP and inserts the route without RTNL.  Device teardown can therefore
remove existing routes between the check and insertion, leaving the newly
inserted route to outlive the device.  Reading /proc/net/x25/route then
dereferences the freed net_device.

Hold RTNL across device lookup and route update so NETDEV_DOWN cannot
pass the check before insertion.  Also remove routes on
NETDEV_PRE_TYPE_CHANGE and NETDEV_UNREGISTER as a final teardown
safeguard.

Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
---
 net/x25/af_x25.c    | 1 +
 net/x25/x25_route.c | 6 +++++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/x25/af_x25.c b/net/x25/af_x25.c
index 802688d5ad568..4f8ed4cd33f21 100644
--- a/net/x25/af_x25.c
+++ b/net/x25/af_x25.c
@@ -228,6 +228,7 @@ static int x25_device_event(struct notifier_block *this=
, unsigned long event,
 =09=09=09break;
 =09=09case NETDEV_PRE_TYPE_CHANGE:
 =09=09case NETDEV_UNREGISTER:
+=09=09=09x25_route_device_down(dev);
 =09=09=09x25_link_device_down(dev);
 =09=09=09break;
 =09=09case NETDEV_CHANGE:
diff --git a/net/x25/x25_route.c b/net/x25/x25_route.c
index b28055f852df4..78772669ea412 100644
--- a/net/x25/x25_route.c
+++ b/net/x25/x25_route.c
@@ -14,6 +14,7 @@
=20
 #include <linux/if_arp.h>
 #include <linux/init.h>
+#include <linux/rtnetlink.h>
 #include <linux/slab.h>
 #include <net/x25.h>
=20
@@ -174,15 +175,18 @@ int x25_route_ioctl(unsigned int cmd, void __user *ar=
g)
 =09if (rt.sigdigits > 15)
 =09=09goto out;
=20
+=09rtnl_lock();
 =09dev =3D x25_dev_get(rt.device);
 =09if (!dev)
-=09=09goto out;
+=09=09goto out_unlock;
=20
 =09if (cmd =3D=3D SIOCADDRT)
 =09=09rc =3D x25_add_route(&rt.address, rt.sigdigits, dev);
 =09else
 =09=09rc =3D x25_del_route(&rt.address, rt.sigdigits, dev);
 =09dev_put(dev);
+out_unlock:
+=09rtnl_unlock();
 out:
 =09return rc;
 }
--=20
2.43.0


