Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.198.224.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030579;
	b=1ekp/isEhMn2H1QaP4tCWab20mQR448lBch3Cd2gu34Zdgh3IphbvocydOsJ8yOo05g+
	 48Ezc1tooqZflwKlZ3bCFJ/NFLA0IJVhGJt0MxkY+6e2+W6CNtkbEHOOVDYWE+eCzo+i7
	 4DLcnaOlWmNCI0ZAxZxBLRW97Vr0c3uMi28ckaeFRl4dRIO1d7HcjXrm/k0gUfC/ap8VL
	 R5ov7GqGGlT4yYAPTQuplTXsdXyWyAQJ0qSopXzJgPb5URZ6oKLhoqTVChr5GWC+TLe5j
	 zVZw8aOnPsAA4H36TdrplweYGbLyR8p28QtKoUI/tHKB0ci4MAD2ImONIkDXYwii17g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030579;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Spam-Status:
	 X-Spam-Checker-Version:X-purgate-type:X-purgate-ID:X-purgate;
	bh=RrQksBNq8Eh7diFd3z7qFLVGgkfHUQDSDgI6UdWFtjE=;
	b=kfv7/zYWDPhvYkBmsDs2IBvlQUfjaV8RHhBl8ENyBE3XkplH8BxgbzAsedJhkr+PD85q
	 X47dCFwJ8TeEG/D+ivP6caSr6UxnqMXzKu8FnZR+Eqxxd1f1oE3a5J5ChqycKIBoHVQv7
	 TM8d9VNRNZJc6H1HHDNSXkXi2sP8sR/PuIUeH3wRjwpmjz4cARiyWK211U+f+P227eFMW
	 cLKmMY063WIVcvwUiIp7X/2W6h/CKn7lksBfg5Jfa1yZKsJxPwWvSH7EI2qw8q4UV9nz4
	 9IvayvsTlfZdXBHka0XeUDUgYLSfxxLhcPOzD8xXJxkYA+m8KzGP1Gn3lBwKl7IB8wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=temperror header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=CN3i7o68;
	arc=none smtp.remote-ip=91.198.224.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [91.198.224.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4B2606A31C;
	Mon, 30 Nov 2026 09:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC4B2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=CN3i7o68
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.92)
	(envelope-from <prvs=68083b2ac5=ms@dev.tdt.de>)
	id 1xXxay-00Dzsd-7P; Mon, 30 Nov 2026 10:22:48 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.92)
	(envelope-from <ms@dev.tdt.de>)
	id 1xXxax-00AKoy-2I; Mon, 30 Nov 2026 10:22:47 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1796030566;
	bh=RrQksBNq8Eh7diFd3z7qFLVGgkfHUQDSDgI6UdWFtjE=;
	h=From:Date:Subject:To:Cc:From;
	b=CN3i7o68A1Ok5svVRatntIrKhrnUOg4Nwbu8QF6D4hURUaweJoopd0YlEDENPX4mx
	 ilEQmnwu/jtz42s4vnlDaMk1ddMF5VvKL7wi9/lSUmYNN5uaCgUdpsn0w7pq0/UI7Q
	 dRH8n9VD98tGvSfRQySR+YkGb4jykAHS+ee+MVamFoLUhmJ5lvSbp39cEeBgSqonhJ
	 HqyqSHcPtfTMx0eKxiMxqz6XHMDhE8WauHjZ3LI06Kn+z9KHzTgD/fxvX6qW3VB+oT
	 a2L+kr3oqi9eh6t+dFWQ+8GB7PdKkvyio3uB9jr7+5Qjcczu7kNOTloGNsZ+/wtVhP
	 6VR8179U1oOZA==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id 6A65B240040;
	Mon, 30 Nov 2026 10:22:46 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id 62620240036;
	Mon, 30 Nov 2026 10:22:46 +0100 (CET)
Received: from [127.0.1.1] (unknown [10.2.3.19])
	by mail.dev.tdt.de (Postfix) with ESMTPSA id 3842F2A88C;
	Mon, 30 Nov 2026 10:22:46 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
Date: Mon, 30 Nov 2026 10:22:41 +0100 (CET)
Subject: [PATCH net v2] net: wan: lapbether: validate the frame length in
 lapbeth_rcv()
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
Message-ID: <20261130-lapbether-length-v2-1-db62bd1e2ea7@dev.tdt.de>
X-B4-Tracking: v=1; b=H4sIAGBADWsC/x3MQQqAIBBG4avErBNMI6qrRIup/nIgLFQiiO6et
 PwW7z0UEQSR+uKhgEuiHD7DlAXNjv0GJUs2GW2aqrJa7XxOSA5B7fBbcortrDuu2wkNU87OgFX
 ufzmQR6LxfT8BjHEdZwAAAA==
X-Change-ID: 20261130-lapbether-length-a3c09a48be6a
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Hui Peng <benquike@gmail.com>, linux-x25@vger.kernel.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	Martin Schiller <ms@dev.tdt.de>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796030566; l=3105;
 i=ms@dev.tdt.de; s=20260220; h=from:subject:message-id;
 bh=isHi9i+mOns5SYMCqhBGrW1I32yAd/bwrdLxwE6gIdw=;
 b=VDbp+6UoVbDxW0xfJPMg3oPybsw6W96hpXRkk70QZn8wW60YpWxn3esfnmHfea80beRNY+oCY
 ow5NRUiRabyCq6VYUCvv1touONiKZSVAMkI+JCxSjawZ8UOphSw0GB1
X-Developer-Key: i=ms@dev.tdt.de; a=ed25519;
 pk=MAojd7D5IafMnqCYSFC7hY/u/jppX58CLIEhsEsSOYE=
X-purgate-type: clean
X-purgate-ID: 151534::1796030567-62415D96-E4E1A722/0/0
X-purgate: clean

From: Hui Peng <benquike@gmail.com>

lapbeth_rcv() takes the length of the LAPB frame from a 2-byte field in
front of it and trims the skb to that length with skb_trim().
skb_trim() only works on linear skbs: a nonlinear skb hits the
WARN_ON() in __skb_set_length() and is not trimmed at all, so LAPB
gets the Ethernet padding as part of the frame. A length field that is
larger than the received data is not caught either.

Use pskb_trim_rcsum(), which trims nonlinear skbs as well, and drop
frames whose length field is larger than the received data. Count a
frame in the statistics only once it has been accepted.

This is easy to trigger without kernel changes: a packet socket with
a virtio-net header and a small hdr_len builds a nonlinear skb for a
frame larger than a page, and a veth pair hands it to lapbether
unchanged. With a length field shorter than the frame, an unpatched
kernel warns:

  WARNING: ./include/linux/skbuff.h:3347 at skb_trim+0xf/0x18, CPU#0: x25test/26
  Call Trace:
   <IRQ>
   lapbeth_rcv+0x130/0x178
   __netif_receive_skb_one_core+0x3e/0x44
   process_backlog+0x85/0x1c5
   __napi_poll.constprop.0+0x1f/0x107
   net_rx_action+0x134/0x26c
   handle_softirqs+0x14c/0x2e5

With this patch the frame is trimmed without a warning.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Hui Peng <benquike@gmail.com>
[ms: also drop frames shorter than their length field, new message]
Signed-off-by: Martin Schiller <ms@dev.tdt.de>
---
v2 (Martin Schiller):
- also drop frames whose length field is larger than the received data
- new subject and commit message that describe the actual change; v1
  also mentioned pskb_may_pull() and headroom changes that were not
  part of the patch
- add how to trigger the warning
- drop the Assisted-by line; v1 said an LLM was used, without naming
  which
- v2 was prepared with the help of an AI assistant (Claude, Anthropic)
- Link to v1: https://lore.kernel.org/all/20260919223433.3882618-1-benquike@gmail.com/
---
 drivers/net/wan/lapbether.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wan/lapbether.c b/drivers/net/wan/lapbether.c
index c3630a82913bfa300d6e9add078b9bfab51755cc..b1996297cfc54510c364855f4ce5485c7a6927f6 100644
--- a/drivers/net/wan/lapbether.c
+++ b/drivers/net/wan/lapbether.c
@@ -133,11 +133,14 @@ static int lapbeth_rcv(struct sk_buff *skb, struct net_device *dev,
 		goto drop_unlock;
 
 	len = skb->data[0] + skb->data[1] * 256;
-	dev->stats.rx_packets++;
-	dev->stats.rx_bytes += len;
 
 	skb_pull(skb, 2);	/* Remove the length bytes */
-	skb_trim(skb, len);	/* Set the length of the data */
+	/* Drop frames that are shorter than their length field */
+	if (len > skb->len || pskb_trim_rcsum(skb, len))
+		goto drop_unlock;
+
+	dev->stats.rx_packets++;
+	dev->stats.rx_bytes += len;
 
 	err = lapb_data_received(lapbeth->axdev, skb);
 	if (err != LAPB_OK) {

---
base-commit: e2fb9368a41662bc54624f9be87ea8989b109306
change-id: 20261130-lapbether-length-a3c09a48be6a

Best regards,
-- 
Martin Schiller <ms@dev.tdt.de>

