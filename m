Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796608134;
	b=hXBqNP3cqJKR2YRLeGwwJM7PZ2tyjc6t0uyUxYGbfH7GmIJfhX1ELtugJN/XtmOeug/Z
	 4miIeXSUhZxPfuE6rqbJcaqu62h/pSysuuK+IlHJrJzw1W+HG8LjCP7yR6rgf1OQDwrsp
	 XO6OkqDp2qTlZtz5KYq32k5LRHWMnX7RViFrLHdkkeCX6dQ9/r+uraMJjKB0AlRWjG1/P
	 +bBuHoQyihSSHeg3lgkYydfnUn1zx7T6tOWTReswQFPbSobd0rrJT9yxig6WYy4TyTCwy
	 DEiW++EPd59Crwos9PohDvQK5rD52ds5uCdkQeJsINFuI4jZVEtJgInSyAX+oYfFVSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608134;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X/2CW7hneFtAJnhiw80OJp4JErHxerYjy46223QqGRw=;
	b=yMspPsYu/rKCRYeBP5TKz4DjBgr1FoFkuv74MBkO9j04yoL6/Z/V2Vz5vhX5ycqPL6iT
	 5XqOJH4HKwy+sy2sE6G9fDSZ4DoO+1K7P0YP20SkSOPhpY0YaG8U9aR7wRXkC5r8+hAaN
	 hguHVM/z8EUs54aPm/0z+Z2FzvTG3WMDij5UARN37nlZ4WBK6omlRPTZlGWODZi/xWrck
	 S7RU2D+AKbpUOjnGIHziSXdcgnPbJOJZi/Vw5Fj63tDtklXSGq7e/mIw67sMHpG1OQjYX
	 RmtPLuQIQgZdiGL8Q1fxcWQaLUHbT/0OVYKm+KSVgb4zmZzWf527nW8uxP9FRjdtY3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ad+6yiF5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D76606A688;
	Mon,  7 Dec 2026 01:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ad+6yiF5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796608134;
	b=qKVPmfZun8Tfn4tSyh46wYLXCSgZdO4Q593CWJsCKafj43olj+wTZJYS/w/ruTTkKkK1
	 bQySpB2Tfmeh9abKvEVjwk8i8P7EMK1ylcgOkPNuIJQrmT0Hd6/AbK3h2vkDMvN240XkO
	 IPuntdbO2+7PYovn84ktTFv1qemSW/l/sq0p5JQpYoUvD94hoIHrM5+vd/F+Hn5gCb/Er
	 8koVhx4ncH4+thnGj8vplJv0HF9ud/0wB23Eiv5vISqxITFov6S0RyE6fGaVwwRYnC3Zp
	 +E2FzLgzqj0tqGr8ANwk2/oHFXmWmJj2T2nzVFXfSGbymh1gurho3yBaT7A7jVrqO9g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796608134;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=X/2CW7hneFtAJnhiw80OJp4JErHxerYjy46223QqGRw=;
	b=e/it5esCZV3riUpvMV8YztDa8M8Oyl6/1XklOJZjo8uaZiXkSLWczZopLmMz1V3gpoVZ
	 x/NnBl41R/oEpQukYbQlikvQ4HZtmMjYvKgTAYIw9tz/1smEoiQqtcY3cbZg3LoRauI2b
	 hAE2PtNzeCYNdQwBO9nDz+MOcBZXU/JbLpFu406rZX+J2pO/ZNACbfRQDPtNABhYLjMTI
	 QkDAurNDTSXocFxkMPRlZzfzFuhfQR5OlbuvGQyhlUaGfLBIcwM0f64Bl64G2QqW85inY
	 ed7vHsVFQDHTxnCC8FXhaZLAE8HVGIBInoLDiCNKITqCSie/bNhAU+2UlA/vw6VcEGQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 069DC1F00A10;
	Mon,  7 Dec 2026 01:48:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796608134;
	bh=X/2CW7hneFtAJnhiw80OJp4JErHxerYjy46223QqGRw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ad+6yiF5XPx02Mwl/WuYWiL4ziRUSkUqqxy2sjzlKzuetBMD7gegPCebrtR6F3HAj
	 ek2e+9xw6NnmHklGKAOpytIrjBblyzmSn0nvgsvBFn4L4j63IG14HUzptI+mvxhK5T
	 /9AJPNgADkWsOFBhhzHxr0y2CQ9IzrsXehmKb97o18MfkbOQ2hzmBPzuw47WRw+TiW
	 L5mao8BztvId+NqyfvQY3lbBCep+W81afJyX79t3XgGxKJnAsTFsU1ed/1oUgDylfP
	 ICgFnmOejU4d1MgxZCrWGleOhpWMs5CqQzfUrOsL1VkfS8nylMFeK/ENPtxSpefg/2
	 hDNIXnwB0WlHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 81AC550A3C;
	Mon,  7 Dec 2026 01:48:53 +0000 (UTC)
From: Yu Gao via B4 Relay <devnull+SuperSkidder.qq.com@kernel.org>
Date: Sun, 06 Dec 2026 17:48:52 -0800
Subject: [PATCH net v4 2/3] net: lapbether: bound the receive queue
X-Mailing-List: linux-x25@vger.kernel.org
List-Id: <linux-x25.vger.kernel.org>
List-Post: <mailto:linux-x25@vger.kernel.org>
List-Help: <mailto:linux-x25+help@vger.kernel.org>
List-Subscribe: <mailto:linux-x25+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-x25+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-x25+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-lapb-unlock-v4-v4-2-f439202955d6@qq.com>
References: <20261206-lapb-unlock-v4-v4-0-f439202955d6@qq.com>
In-Reply-To: <20261206-lapb-unlock-v4-v4-0-f439202955d6@qq.com>
To: netdev@vger.kernel.org, Martin Schiller <ms@dev.tdt.de>
Cc: Eric Dumazet <edumazet@kernel.org>, Hillf Danton <hdanton@sina.com>, 
 Simon Horman <horms@kernel.org>, Xie He <xie.he.0141@gmail.com>, 
 linux-doc@vger.kernel.org, 
 syzbot+059a2795ad4cff2a2695@syzkaller.appspotmail.com, 
 Jakub Kicinski <kuba@kernel.org>, linux-x25@vger.kernel.org, 
 "David S. Miller" <davem@davemloft.net>, 
 syzbot+8328573e4d0514392471@syzkaller.appspotmail.com, 
 Shuah Khan <skhan@linuxfoundation.org>, Jonathan Corbet <corbet@lwn.net>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, Randy Dunlap <rdunlap@infradead.org>, 
 Willem de Bruijn <willemb@google.com>, Paolo Abeni <pabeni@redhat.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796608132; l=5151;
 i=SuperSkidder@qq.com; s=20261125; h=from:subject:message-id;
 bh=VTPe6N48ZPPFvmjKogQy4gGP1gnU1DjhBVPYR8koEXk=;
 b=2B53Oc/EDOAHvlq3w8FoaYKCQueFRQsR1Ou3UtwiVMGoprMkh1xoay/1h3ZmqQmOWl4ecSjee
 8Fek1nN/XRQCKEl2xNjiMBqrrH30ZNN4ecC8A0QBRosic0xWZBntCgD
X-Developer-Key: i=SuperSkidder@qq.com; a=ed25519;
 pk=HtDU+fHDhp/b7yb+opRFNaSEtNxybJRlJ2dM9BnxMwU=
X-Endpoint-Received: by B4 Relay for SuperSkidder@qq.com/20261125 with
 auth_id=1634
X-Original-From: Yu Gao <SuperSkidder@qq.com>
Reply-To: SuperSkidder@qq.com
Content-Transfer-Encoding: 7bit

From: Yu Gao <SuperSkidder@qq.com>

lapbeth queues LAPB's indications on rx_queue and passes them up from
its NAPI poll. Nothing limits that queue since the commit below, so it
grows when indications are produced faster than the poll delivers
them. The next patch makes that easier to hit: with it, a peer
flooding SABM and DISC kept the queue growing. With this patch the
queue stays bounded in that test.

Refuse a data frame once rx_queue is longer than netdev_max_backlog.
LAPB then does not acknowledge it and the peer sends it again.

Never refuse a connect or disconnect indication, but let it replace
the ones at the tail of the queue that it makes irrelevant: a
disconnect replaces any of them, a connect only another connect. The
X.25 layer ends up in the same link state, and at most two of them
follow the last data frame.

Purge the queue on close, so that stale entries are neither delivered
nor counted against the limit after the device is reopened.

Fixes: 514e1150da9c ("net: x25: Queue received packets in the drivers instead of per-CPU queues")
Signed-off-by: Yu Gao <SuperSkidder@qq.com>
---
 drivers/net/wan/lapbether.c | 63 ++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 53 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wan/lapbether.c b/drivers/net/wan/lapbether.c
index c3630a829..ce877d57c 100644
--- a/drivers/net/wan/lapbether.c
+++ b/drivers/net/wan/lapbether.c
@@ -39,6 +39,7 @@
 #include <linux/lapb.h>
 #include <linux/init.h>
 
+#include <net/hotdata.h>
 #include <net/netdev_lock.h>
 #include <net/x25device.h>
 
@@ -158,9 +159,56 @@ static int lapbeth_rcv(struct sk_buff *skb, struct net_device *dev,
 	return 0;
 }
 
-static int lapbeth_data_indication(struct net_device *dev, struct sk_buff *skb)
+/* Queue an indication for the X.25 layer.
+ *
+ * A data frame is refused once the queue is longer than netdev_max_backlog.
+ * LAPB then leaves the frame unacknowledged and the peer sends it again.
+ *
+ * A link state change is never refused. It replaces the link state changes
+ * at the tail of the queue that no longer matter once it is delivered, so
+ * that those cannot pile up either.
+ */
+static int lapbeth_queue_rx(struct net_device *dev, struct sk_buff *skb)
 {
 	struct lapbethdev *lapbeth = netdev_priv(dev);
+	struct sk_buff_head replaced, *queue;
+	u8 type = skb->data[0];
+	struct sk_buff *tail;
+	unsigned long flags;
+
+	queue = &lapbeth->rx_queue;
+	__skb_queue_head_init(&replaced);
+
+	spin_lock_irqsave(&queue->lock, flags);
+	if (type == X25_IFACE_DATA) {
+		if (skb_queue_len(queue) > READ_ONCE(net_hotdata.max_backlog)) {
+			spin_unlock_irqrestore(&queue->lock, flags);
+			DEV_STATS_INC(dev, rx_dropped);
+			kfree_skb(skb);
+			return NET_RX_DROP;
+		}
+	} else {
+		/* A disconnect replaces any link state change, a connect
+		 * only another connect.
+		 */
+		while ((tail = skb_peek_tail(queue)) &&
+		       (tail->data[0] == X25_IFACE_CONNECT ||
+			(tail->data[0] == X25_IFACE_DISCONNECT &&
+			 type == X25_IFACE_DISCONNECT))) {
+			__skb_unlink(tail, queue);
+			__skb_queue_tail(&replaced, tail);
+		}
+	}
+	__skb_queue_tail(queue, skb);
+	spin_unlock_irqrestore(&queue->lock, flags);
+
+	__skb_queue_purge(&replaced);
+	napi_schedule(&lapbeth->napi);
+	return NET_RX_SUCCESS;
+}
+
+static int lapbeth_data_indication(struct net_device *dev, struct sk_buff *skb)
+{
 	unsigned char *ptr;
 
 	if (skb_cow(skb, 1)) {
@@ -175,9 +223,7 @@ static int lapbeth_data_indication(struct net_device *dev, struct sk_buff *skb)
 
 	skb->protocol = x25_type_trans(skb, dev);
 
-	skb_queue_tail(&lapbeth->rx_queue, skb);
-	napi_schedule(&lapbeth->napi);
-	return NET_RX_SUCCESS;
+	return lapbeth_queue_rx(dev, skb);
 }
 
 /*	Send a LAPB frame via an ethernet interface
@@ -262,7 +308,6 @@ static void lapbeth_data_transmit(struct net_device *ndev, struct sk_buff *skb)
 
 static void lapbeth_connected(struct net_device *dev, int reason)
 {
-	struct lapbethdev *lapbeth = netdev_priv(dev);
 	unsigned char *ptr;
 	struct sk_buff *skb = __dev_alloc_skb(1, GFP_ATOMIC | __GFP_NOMEMALLOC);
 
@@ -274,13 +319,11 @@ static void lapbeth_connected(struct net_device *dev, int reason)
 
 	skb->protocol = x25_type_trans(skb, dev);
 
-	skb_queue_tail(&lapbeth->rx_queue, skb);
-	napi_schedule(&lapbeth->napi);
+	lapbeth_queue_rx(dev, skb);
 }
 
 static void lapbeth_disconnected(struct net_device *dev, int reason)
 {
-	struct lapbethdev *lapbeth = netdev_priv(dev);
 	unsigned char *ptr;
 	struct sk_buff *skb = __dev_alloc_skb(1, GFP_ATOMIC | __GFP_NOMEMALLOC);
 
@@ -292,8 +335,7 @@ static void lapbeth_disconnected(struct net_device *dev, int reason)
 
 	skb->protocol = x25_type_trans(skb, dev);
 
-	skb_queue_tail(&lapbeth->rx_queue, skb);
-	napi_schedule(&lapbeth->napi);
+	lapbeth_queue_rx(dev, skb);
 }
 
 /*	Set AX.25 callsign
@@ -352,6 +394,7 @@ static int lapbeth_close(struct net_device *dev)
 		pr_err("lapb_unregister error: %d\n", err);
 
 	napi_disable(&lapbeth->napi);
+	skb_queue_purge(&lapbeth->rx_queue);
 
 	return 0;
 }

-- 
Git-157)


