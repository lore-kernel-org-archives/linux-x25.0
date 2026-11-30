Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.235
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040961;
	b=Wg0+Ck8hN8JKfzEawRHEZlBGxcuSwPxlmR19M5UEP3DZEjF2NSw4gW0xQ+c1xC943e2L
	 iOGjfBhfvEBLHUbmHoxEffyxJ+juFuOYZYkPyonEpyu1wCKh64GNwUrR9bS+wBjVCM85L
	 4a0aHKfEjpHcp6ztUl2jAsDuhenTsewg1XUOTGrpfZS5hzy9SYLJ1tCT5SQ/EnFoCo4NF
	 SlUNcLXmjGdgps6FFif/BdeWZamEip/eUx7aCzMQ0F5HCg1IAHZOQIMLgXxAgU2BS8FfR
	 NHUyiHISackvRBD2uCS8ZAXmbTCxfV5nL5cNP2S1Rv7VWJBU+X6LstlxsYg4eY4c10A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040961;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-OQ-MSGID:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4kvqJDrQhalMC23WfYiXeQMKvw+JZIb01KB71H7O0hc=;
	b=4uNlsSfi8/XXdrRktjoloMsyaZ3t91P6xCEfMieg4HUNYcGuyzSkcrb8GPduCwxpaNPN
	 q1704AROXioQS8o1kQoDZba2/EIbs8SVPtbb5OG+IdCBNzdHOFqkKs2L+hDK96KaANG77
	 fIkf4ZSrHDemHB6eIGfWNVdMBSCVS+myl6ECm2utnxMK8QCgYFllUq1skAVYPE+/j7GUW
	 sPJWsSAxpVDvs3yqxManDivoBUkO4Rz4oPjjxDTalbzbrKFj2d2iMEIhn2bR4t+1wjmrZ
	 HMGF3Teztz39rQoTYWPNrIPfNCBPxaCikBary1xUzkuT+U/zuIo1ZvUe4QpBVTwEZUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=chKN8jHl;
	arc=none smtp.remote-ip=203.205.221.235
Received: from out203-205-221-235.mail.qq.com (out203-205-221-235.mail.qq.com [203.205.221.235])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 758E5606A325;
	Mon, 30 Nov 2026 12:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 758E5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=chKN8jHl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796040952; bh=4kvqJDrQhalMC23WfYiXeQMKvw+JZIb01KB71H7O0hc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=chKN8jHlfH4xrQQKQBiEFGuyrq0fmGU4l3bTl6Oznv02rtUKZuDgwEL76JzJ2UOzc
	 suhF3Hi1RPelZBHay45Sj6t9rGdGk7KI60oPWqKYSphR7nVYSCe5OyBmabaEWxZogi
	 wzFyLpl1Zt5ZwIFZ+MN3dBaoOcxlyVOT/izzdfGE=
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([124.112.255.123])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 3EE06662; Mon, 30 Nov 2026 20:15:46 +0800
X-QQ-mid: xmsmtpt1796040949tobk8hczo
Message-ID: <tencent_13BADC934C9BDBCE7D204DEAA2DC1D403705@qq.com>
X-QQ-XMAILINFO: NAuAIaytDrXpgUq5gNAxHD09SlF2t3HgXyaO1VkjSNHNIIDWrkgsKBaU1hgtSV
	 5C830ZEfnBdnIHtD8oWIwHs4ggXr/OKamB3vnRbOLrshMZqSE54bfM2OHRm+KYOPAAjAtuUZYqfE
	 68pj/WdHLyA/fgp95k3qZRQgfprQYE/FwAerEjbNC+t5kDU/TxslTXq7WCHK1V4oOJOWruWhK09f
	 /Mz5QhFXsHkaZf63MEFfIEDfD+SmLslZKeo7tMEmfuhPUsEstLRxNOE88HY7r786FzYSm5ub5s3z
	 WKBkB2X3fSGNquGFycqN3aEDL2sZkSPtCaYhFKOlCHOU0yamUMsii8HMpjKrPQZsFqYMh8Bn4kQR
	 wzRn0J+h7YsEyNe777F2838erp6fD0lNrnIFyrf1vh1/fzdR/7hOYPu4PLMkixK5q0fy5UBRe/eH
	 8NsOPS0fyuDrowq4niRL7msnNWhvyngHgRZBabH03wRsMJO2POquAFs663XJsAz3tohsRrLqPO6w
	 FTJwJLG6GY0ERvhcN6llSOzEbUrncEnbl6jmRX87Ecq6zZA2IFztGRdRXz5GY5wFIfjnVs2t+nCr
	 jYh5o3etEbgpFuVjWbUkUdco2hAUa392BvvIQ/lIlc5OutvzFq5oldMMV8IGBSYjHI7oKsHp/JQt
	 oaFjyqtMMAvwPNEmVZfxLfvAKroMLaq/c0r/WYzgJqgQb+fbxZ2dztZLTR+C7kWKgZLRUG2ofcMl
	 EtZpoOs9RXTJFN8ScVmNiWl1RitThWfhTYh2wq2wYVqntVUKTJha6cqLtT6NJEwOND4H7jzP9Ghw
	 YkW8P9R1xwwrH2g11UNOM4yg+x9rA8tiFzijBGXbq7AFzNKaFveREgx49/ITpQB40HLAHdMVlhf1
	 OMP8ypaIZBZNlTQOF3kYNolCJHcQpS9oFxQOZDBJ4ojRlPVJh8Ph5f9gu8uBjJnqWs2d5E7DbyFF
	 oj+Sj2uyH0PZ1PAEDxFIOsEArn2RrYsOlSNcbHV0yGz6kjFMz7UcPFK42g6YwFIC7SNZrT69p3WE
	 t8QQOPZdc4Mko4VAuikMcz4xJtVqbhL8uFBD8yp7lFEOkFYPAGRRTb5IK3JcSK6albjTOeOHtrip
	 CmK+h0GAWVg5GAOuw76IZWXHPZPg==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
Sender: superskidder@qq.com
From: Yu Gao <SuperSkidder@qq.com>
Date: Mon, 30 Nov 2026 20:14:48 +0800
Subject: [PATCH net v2 2/2] net: lapb: transmit frames outside the protocol
 lock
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
Content-Transfer-Encoding: 7bit
X-OQ-MSGID: <20261130-lapb-unlock-v2-2-6b2e44e3f69a@qq.com>
References: <20261130-lapb-unlock-v2-0-6b2e44e3f69a@qq.com>
In-Reply-To: <20261130-lapb-unlock-v2-0-6b2e44e3f69a@qq.com>
To: Martin Schiller <ms@dev.tdt.de>, netdev@vger.kernel.org
Cc: syzbot+8328573e4d0514392471@syzkaller.appspotmail.com, 
 Eric Dumazet <edumazet@kernel.org>, Simon Horman <horms@kernel.org>, 
 linux-x25@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, Hillf Danton <hdanton@sina.com>, 
 Willem de Bruijn <willemb@google.com>, Xie He <xie.he.0141@gmail.com>, 
 syzbot+059a2795ad4cff2a2695@syzkaller.appspotmail.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796040946; l=11112;
 i=SuperSkidder@qq.com; s=20261125; h=from:subject:message-id;
 bh=pXBaH9rNYqU94+xxHpYhG/9Ox0oW/ElgxA8Skkk3ykg=;
 b=xGi4nLyyPm88Ck/tRMmuXS/1JDgVwioLG8MCX9HydU2E5ZbdDMxKae1EdtOq+QQyq2xweIlsi
 5wmKcdFJLsYABc74nyobI+u45MzS4Zv+uljxrrACnjUIyu+lyUYzGUg
X-Developer-Key: i=SuperSkidder@qq.com; a=ed25519;
 pk=HtDU+fHDhp/b7yb+opRFNaSEtNxybJRlJ2dM9BnxMwU=

LAPB calls the data_transmit() callback with lapb->lock held. lapbeth
passes the frame to dev_queue_xmit(), and if the underlying device is
a tunnel routed back through a lapbeth device, the frame re-enters
lapbeth_xmit() and LAPB under the TX lock and up_lock. syzbot reports:

  lapb_list_lock --> &lapb->lock --> _xmit_X25#2
  lapb_list_lock --> _xmit_X25#2 --> &lapbeth->up_lock

Queue frames on a per-instance FIFO under lapb->lock and pass them to
the driver after the lock is dropped. One caller drains the FIFO at a
time, which keeps the frames in order.

hdlc_x25 sends the frames right after the lock is dropped. lapbeth
calls into LAPB with its TX lock and up_lock held, so it sets the new
schedule_tx() callback and sends them from its NAPI poll instead.

Each frame records the TX recursion level at which it was queued, and
that level is restored around data_transmit(), so a looped frame still
counts against XMIT_RECURSION_LIMIT.

On NETDEV_GOING_DOWN, LAPB flushes the queued frames, including the
final DISC, and waits for a running sender before ndo_stop. Frames
produced after that are dropped.

With both patches, the syzbot reproducers and tunnel loops through one
or two lapbeth devices no longer report lock cycles. hdlc_x25 was only
build-tested.

Fixes: b491e6a7391e ("net: lapb: Add locking to the lapb module")
Suggested-by: Willem de Bruijn <willemb@google.com>
Reported-by: syzbot+059a2795ad4cff2a2695@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=059a2795ad4cff2a2695
Reported-by: syzbot+8328573e4d0514392471@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=8328573e4d0514392471
Signed-off-by: Yu Gao <SuperSkidder@qq.com>
---
 drivers/net/wan/lapbether.c | 10 +++++
 include/linux/lapb.h        |  3 ++
 include/net/lapb.h          |  6 +++
 net/lapb/lapb_iface.c       | 94 +++++++++++++++++++++++++++++++++++++++------
 net/lapb/lapb_timer.c       |  4 +-
 5 files changed, 103 insertions(+), 14 deletions(-)

diff --git a/drivers/net/wan/lapbether.c b/drivers/net/wan/lapbether.c
index c3630a8..698d1ae 100644
--- a/drivers/net/wan/lapbether.c
+++ b/drivers/net/wan/lapbether.c
@@ -93,6 +93,8 @@ static int lapbeth_napi_poll(struct napi_struct *napi, int budget)
 	struct sk_buff *skb;
 	int processed = 0;
 
+	lapb_transmit_pending(lapbeth->axdev);
+
 	for (; processed < budget; ++processed) {
 		skb = skb_dequeue(&lapbeth->rx_queue);
 		if (!skb)
@@ -306,6 +308,13 @@ static int lapbeth_set_mac_address(struct net_device *dev, void *addr)
 	return 0;
 }
 
+static void lapbeth_schedule_tx(struct net_device *dev)
+{
+	struct lapbethdev *lapbeth = netdev_priv(dev);
+
+	napi_schedule(&lapbeth->napi);
+}
+
 static const struct lapb_register_struct lapbeth_callbacks = {
 	.connect_confirmation    = lapbeth_connected,
 	.connect_indication      = lapbeth_connected,
@@ -313,6 +322,7 @@ static const struct lapb_register_struct lapbeth_callbacks = {
 	.disconnect_indication   = lapbeth_disconnected,
 	.data_indication         = lapbeth_data_indication,
 	.data_transmit           = lapbeth_data_transmit,
+	.schedule_tx             = lapbeth_schedule_tx,
 };
 
 /* open/close a device
diff --git a/include/linux/lapb.h b/include/linux/lapb.h
index b5333f9..06e050d 100644
--- a/include/linux/lapb.h
+++ b/include/linux/lapb.h
@@ -36,6 +36,8 @@ struct lapb_register_struct {
 	void (*disconnect_indication)(struct net_device *dev, int reason);
 	int  (*data_indication)(struct net_device *dev, struct sk_buff *skb);
 	void (*data_transmit)(struct net_device *dev, struct sk_buff *skb);
+	/* If set, schedule lapb_transmit_pending() outside the device TX lock. */
+	void (*schedule_tx)(struct net_device *dev);
 };
 
 struct lapb_parms_struct {
@@ -57,6 +59,7 @@ extern int lapb_getparms(struct net_device *dev, struct lapb_parms_struct *parms
 extern int lapb_setparms(struct net_device *dev, struct lapb_parms_struct *parms);
 extern int lapb_connect_request(struct net_device *dev);
 extern int lapb_disconnect_request(struct net_device *dev);
+void lapb_transmit_pending(struct net_device *dev);
 extern int lapb_data_request(struct net_device *dev, struct sk_buff *skb);
 extern int lapb_data_received(struct net_device *dev, struct sk_buff *skb);
 
diff --git a/include/net/lapb.h b/include/net/lapb.h
index 6c07420..08cb5ae 100644
--- a/include/net/lapb.h
+++ b/include/net/lapb.h
@@ -3,6 +3,7 @@
 #define _LAPB_H 
 #include <linux/lapb.h>
 #include <linux/refcount.h>
+#include <linux/wait.h>
 
 #define	LAPB_HEADER_LEN MAX_HEADER		/* LAPB over Ethernet + a bit more */
 
@@ -97,6 +98,10 @@ struct lapb_cb {
 	/* Internal control information */
 	struct sk_buff_head	write_queue;
 	struct sk_buff_head	ack_queue;
+	struct sk_buff_head	tx_queue;
+	wait_queue_head_t	tx_wait;
+	bool			tx_running;
+	bool			tx_stopped;
 	unsigned char		window;
 	const struct lapb_register_struct *callbacks;
 
@@ -109,6 +114,7 @@ struct lapb_cb {
 };
 
 /* lapb_iface.c */
+void lapb_tx_unlock(struct lapb_cb *lapb);
 void lapb_connect_confirmation(struct lapb_cb *lapb, int);
 void lapb_connect_indication(struct lapb_cb *lapb, int);
 void lapb_disconnect_confirmation(struct lapb_cb *lapb, int);
diff --git a/net/lapb/lapb_iface.c b/net/lapb/lapb_iface.c
index 1af36fd..7f17200 100644
--- a/net/lapb/lapb_iface.c
+++ b/net/lapb/lapb_iface.c
@@ -117,6 +117,8 @@ static struct lapb_cb *lapb_create_cb(void)
 
 	skb_queue_head_init(&lapb->write_queue);
 	skb_queue_head_init(&lapb->ack_queue);
+	__skb_queue_head_init(&lapb->tx_queue);
+	init_waitqueue_head(&lapb->tx_wait);
 
 	timer_setup(&lapb->t1timer, NULL, 0);
 	timer_setup(&lapb->t2timer, NULL, 0);
@@ -199,6 +201,7 @@ int lapb_unregister(struct net_device *dev)
 	timer_delete_sync(&lapb->t1timer);
 	timer_delete_sync(&lapb->t2timer);
 
+	__skb_queue_purge(&lapb->tx_queue);
 	lapb_put(lapb);
 	return LAPB_OK;
 out:
@@ -282,6 +285,61 @@ int lapb_setparms(struct net_device *dev, struct lapb_parms_struct *parms)
 }
 EXPORT_SYMBOL(lapb_setparms);
 
+/* Preserve the TX nesting level if another caller sends the frame. */
+#define LAPB_TX_DEPTH(skb) ((skb)->cb[0])
+
+/* One caller drains the FIFO. Other producers leave their frames to it. */
+static void lapb_xmit_queued(struct lapb_cb *lapb)
+{
+	struct sk_buff *skb;
+
+	lockdep_assert_held(&lapb->lock);
+	if (lapb->tx_running)
+		return;
+
+	WRITE_ONCE(lapb->tx_running, true);
+	while ((skb = __skb_dequeue(&lapb->tx_queue))) {
+		int depth = LAPB_TX_DEPTH(skb) - dev_recursion_level();
+		int i;
+
+		spin_unlock(&lapb->lock);
+		for (i = 0; i < depth; i++)
+			dev_xmit_recursion_inc();
+		lapb->callbacks->data_transmit(lapb->dev, skb);
+		for (i = 0; i < depth; i++)
+			dev_xmit_recursion_dec();
+		spin_lock(&lapb->lock);
+	}
+	WRITE_ONCE(lapb->tx_running, false);
+	if (lapb->tx_stopped)
+		wake_up_all(&lapb->tx_wait);
+}
+
+void lapb_transmit_pending(struct net_device *dev)
+{
+	struct lapb_cb *lapb = lapb_devtostruct(dev);
+
+	if (!lapb)
+		return;
+	spin_lock_bh(&lapb->lock);
+	lapb_xmit_queued(lapb);
+	spin_unlock_bh(&lapb->lock);
+	lapb_put(lapb);
+}
+EXPORT_SYMBOL(lapb_transmit_pending);
+
+void lapb_tx_unlock(struct lapb_cb *lapb)
+	__releases(&lapb->lock)
+{
+	if (!skb_queue_empty(&lapb->tx_queue)) {
+		if (lapb->callbacks->schedule_tx)
+			lapb->callbacks->schedule_tx(lapb->dev);
+		else
+			lapb_xmit_queued(lapb);
+	}
+	spin_unlock_bh(&lapb->lock);
+}
+
 int lapb_connect_request(struct net_device *dev)
 {
 	struct lapb_cb *lapb = lapb_devtostruct(dev);
@@ -307,7 +365,7 @@ int lapb_connect_request(struct net_device *dev)
 
 	rc = LAPB_OK;
 out_put:
-	spin_unlock_bh(&lapb->lock);
+	lapb_tx_unlock(lapb);
 	lapb_put(lapb);
 out:
 	return rc;
@@ -357,7 +415,7 @@ int lapb_disconnect_request(struct net_device *dev)
 
 	rc = __lapb_disconnect_request(lapb);
 
-	spin_unlock_bh(&lapb->lock);
+	lapb_tx_unlock(lapb);
 	lapb_put(lapb);
 out:
 	return rc;
@@ -378,11 +436,12 @@ int lapb_data_request(struct net_device *dev, struct sk_buff *skb)
 	if (lapb->state != LAPB_STATE_3 && lapb->state != LAPB_STATE_4)
 		goto out_put;
 
+	LAPB_TX_DEPTH(skb) = dev_recursion_level();
 	skb_queue_tail(&lapb->write_queue, skb);
 	lapb_kick(lapb);
 	rc = LAPB_OK;
 out_put:
-	spin_unlock_bh(&lapb->lock);
+	lapb_tx_unlock(lapb);
 	lapb_put(lapb);
 out:
 	return rc;
@@ -397,7 +456,7 @@ int lapb_data_received(struct net_device *dev, struct sk_buff *skb)
 	if (lapb) {
 		spin_lock_bh(&lapb->lock);
 		lapb_data_input(lapb, skb);
-		spin_unlock_bh(&lapb->lock);
+		lapb_tx_unlock(lapb);
 		lapb_put(lapb);
 		rc = LAPB_OK;
 	}
@@ -441,14 +500,13 @@ int lapb_data_indication(struct lapb_cb *lapb, struct sk_buff *skb)
 
 int lapb_data_transmit(struct lapb_cb *lapb, struct sk_buff *skb)
 {
-	int used = 0;
-
-	if (lapb->callbacks->data_transmit) {
-		lapb->callbacks->data_transmit(lapb->dev, skb);
-		used = 1;
-	}
+	lockdep_assert_held(&lapb->lock);
+	if (lapb->tx_stopped || !lapb->callbacks->data_transmit)
+		return 0;
 
-	return used;
+	LAPB_TX_DEPTH(skb) = max_t(int, LAPB_TX_DEPTH(skb), dev_recursion_level());
+	__skb_queue_tail(&lapb->tx_queue, skb);
+	return 1;
 }
 
 /* Handle device status changes. */
@@ -457,6 +515,7 @@ static int lapb_device_event(struct notifier_block *this, unsigned long event,
 {
 	struct net_device *dev = netdev_notifier_info_to_dev(ptr);
 	struct lapb_cb *lapb;
+	bool quiesce = false;
 
 	if (!net_eq(dev_net(dev), &init_net))
 		return NOTIFY_DONE;
@@ -490,6 +549,11 @@ static int lapb_device_event(struct notifier_block *this, unsigned long event,
 	case NETDEV_GOING_DOWN:
 		if (netif_carrier_ok(dev))
 			__lapb_disconnect_request(lapb);
+		/* Hand the final frames to the driver before it closes.
+		 * ndo_stop unregisters this block, so this is not undone.
+		 */
+		lapb->tx_stopped = true;
+		quiesce = true;
 		break;
 	case NETDEV_DOWN:
 		lapb_dbg(0, "(%p) Interface down: %s\n", dev, dev->name);
@@ -524,7 +588,13 @@ static int lapb_device_event(struct notifier_block *this, unsigned long event,
 		break;
 	}
 
-	spin_unlock_bh(&lapb->lock);
+	if (quiesce) {
+		lapb_xmit_queued(lapb);
+		spin_unlock_bh(&lapb->lock);
+		wait_event(lapb->tx_wait, !READ_ONCE(lapb->tx_running));
+	} else {
+		lapb_tx_unlock(lapb);
+	}
 	lapb_put(lapb);
 	return NOTIFY_DONE;
 }
diff --git a/net/lapb/lapb_timer.c b/net/lapb/lapb_timer.c
index 9fde6cf..6acfdd7 100644
--- a/net/lapb/lapb_timer.c
+++ b/net/lapb/lapb_timer.c
@@ -89,7 +89,7 @@ static void lapb_t2timer_expiry(struct timer_list *t)
 	lapb->t2timer_running = false;
 
 out:
-	spin_unlock_bh(&lapb->lock);
+	lapb_tx_unlock(lapb);
 }
 
 static void lapb_t1timer_expiry(struct timer_list *t)
@@ -202,5 +202,5 @@ static void lapb_t1timer_expiry(struct timer_list *t)
 	lapb_start_t1timer(lapb);
 
 out:
-	spin_unlock_bh(&lapb->lock);
+	lapb_tx_unlock(lapb);
 }

-- 
Git-157)

