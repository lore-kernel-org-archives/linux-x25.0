Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796145515;
	b=cojrcn0ZtznqaJopjXMbe7qE0ETq7qcRj63HR0OSivqfAMIhuTBTwaE48OzZMSQ1+JN+
	 aXBjPlf5HC9sm+37xEA5jC62RmTAb6DJd8N2axpY/+glPZLSapTVtwMKbFRf641GbbzOn
	 jW0tvYuVrGXGrRLiHqtVHd/qjwgALmcVSgJ5XibbSsCAarbnovAZXVRT6BlJFErthpW5R
	 YTIc50I5VtGRlhfRLMb0UWG38jtdk8iZKMHljGNq45sioN8sSeWpvYQtwI3K6jnDfyAec
	 pY/jsbD68Krwr25QYMzRYYYhRJ5uveak9iWZTg3Iy1mLXT/kbNVWB/fxf4P5NJurd4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145515;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0adImC/Zs/HfEDrd3DBat4wB6pyqSB4GiD15pX+rcoI=;
	b=rHUxDB/7pjhjaMA1DtbxZhJR6A6eV6fes2bv66ErTnS8i2ReX2lMo6hVFgygI+oPL16Z
	 O2gNqGUTT+3e3BbSm4s3GiDISIpCFwHM0QkhfE2dahLzumuXjimik77GKfePf6MhTDQ5Q
	 nhsggkOo+mTx6VbV9lcdPaFGqzGNAimvgBP1rFm94VWE4vmA0t6qNQsXwBA+044qFKfn7
	 +pwqEKs3ANunXA3q8PK2cgnzr3idoSa2sKSqMfTr55xu+MXvWeKQh/hyMQXp+svAJ6SEz
	 S7H/TOtOqcIEi8kGUFhRQpcniBiX/T4kkhxrihvrz2Ur+f+sU75mQos7jkyWzsZPVZw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktLqtlGy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67695606A31A;
	Tue,  1 Dec 2026 17:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ktLqtlGy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796145514;
	b=07M141JYLYIIr/Yf3/4gh2559DGOPxwxFrsiKk3028u4ke5HnJv3vcusi0O4wOZqyTN5
	 HfsfZu+FeHuPT63ajG3AScdqHSPbWPHA7rLF5hbrcSz2X/l3HbVKiu8fJefdmWkwMdfPY
	 NHlX8zZMURrN1eDLoyXwa8vXQ3GnAnXKsar/jKjXK/eSyUsi9k6kqJX7twGcSZnz86mfG
	 LhN5ZxBIlbNOnRffRod558cRzjstjVBg0nj0nsFQNf6kNEB1+SzGNkTdQU8N4bnUcDz6N
	 RUqnvxk5wxkh6QVB2ID1pNnC9Q/A0XyLxwRI6vPkYfYFCVqPdFBgHtx5ucFF3cLtZiQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796145514;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0adImC/Zs/HfEDrd3DBat4wB6pyqSB4GiD15pX+rcoI=;
	b=XZmuWowGiilus40IlZrHp3I7VGI2M0Y4G68apVSekTdFHUQKMSSCbCwThH19zksnxdfl
	 keiWtKrQ8hiI2s5r0tDaeLdKpK2QiuQZEhnUYr5LOBuV0qqmS+FVhozhZxaVV+L0DAaHX
	 tIHnW7MI5GcGEo0ntdhkgRHHCiyrty28SkWXs9QJZjuXc55PuxPIZdOOImGpUSQiUb2S8
	 WOTSHnFzs+ZqOkRVvBGRoCnMOkgv1qYFvZQYyNH3cCEo2sTNtjpEDn93mbm7nbMiuZ8EE
	 l9GGtIop9taQ2rgqAPrCaUhKGvDET4fIsDT08jlp7dpe/IlAs/bpv61wEA4UTvcMW7Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0533F1F00897;
	Tue,  1 Dec 2026 17:18:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796145514;
	bh=0adImC/Zs/HfEDrd3DBat4wB6pyqSB4GiD15pX+rcoI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ktLqtlGy6QXfGSlVXxI3YgaBMPFAKYFXHjyELozZI1jz0gL/mQCpZkGXceBOvFRE9
	 xUKcfn10xrwWrxauxaqcaAsR0nHElFbEoeDmqUGNW0DQT1/7a6Cy/k2VyvGjulCAlO
	 t4OMsqKs/0LQyS02ZvGYmiz17ccmrPeRVyGCZHnqlnvzz8g4h8B8KAWsvrETSOM4y7
	 Y2ctVV/R6rs0Kw0v1Rk6fa+9f6MPjsuFT+PXICsB6Ta1m6iphZRp8wUB6uQBM/okzR
	 62yhc01egZKNmW8Fj1qmgSKGbfUHgwcgmQggbz+VGdKXjdOY2BEGYAT+STXjDMNCt2
	 OghRlJWf0DkiA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 842264EECB;
	Tue,  1 Dec 2026 17:18:23 +0000 (UTC)
From: Yu Gao via B4 Relay <devnull+SuperSkidder.qq.com@kernel.org>
Date: Wed, 02 Dec 2026 01:18:16 +0800
Subject: [PATCH net v3 1/3] net: lapb: drop lapb_list_lock before waiting
 for users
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
Message-Id: <20261202-lapb-unlock-v3-v3-1-65b6ce65141b@qq.com>
References: <20261202-lapb-unlock-v3-v3-0-65b6ce65141b@qq.com>
In-Reply-To: <20261202-lapb-unlock-v3-v3-0-65b6ce65141b@qq.com>
To: Martin Schiller <ms@dev.tdt.de>, netdev@vger.kernel.org
Cc: Hillf Danton <hdanton@sina.com>, 
 "David S. Miller" <davem@davemloft.net>, Simon Horman <horms@kernel.org>, 
 Xie He <xie.he.0141@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Eric Dumazet <edumazet@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
 Willem de Bruijn <willemb@google.com>, 
 syzbot+8328573e4d0514392471@syzkaller.appspotmail.com, 
 linux-doc@vger.kernel.org, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, linux-x25@vger.kernel.org, 
 syzbot+059a2795ad4cff2a2695@syzkaller.appspotmail.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796145501; l=1704;
 i=SuperSkidder@qq.com; s=20261125; h=from:subject:message-id;
 bh=J8JVzgbrLLggobhJ7LqnQGAK3PR2Ae6Z2YOD0Ip9b7U=;
 b=zlyvuW6azYYO8DLsfIDHKVsywaeWg7zw9LfllAcP2jS2QiDNv40dlzHIsVAOhuHXShWNu0D30
 VXkmRS9gWDvC3Np5TwgMwQEwIUhx+7kr2NMiVNgadJ8jMIpbmHP7puJ
X-Developer-Key: i=SuperSkidder@qq.com; a=ed25519;
 pk=HtDU+fHDhp/b7yb+opRFNaSEtNxybJRlJ2dM9BnxMwU=
X-Endpoint-Received: by B4 Relay for SuperSkidder@qq.com/20261125 with
 auth_id=1634
X-Original-From: Yu Gao <SuperSkidder@qq.com>
Reply-To: SuperSkidder@qq.com
Content-Transfer-Encoding: 7bit

From: Yu Gao <SuperSkidder@qq.com>

lapb_unregister() sleeps in usleep_range() under
write_lock_bh(&lapb_list_lock) while waiting for other users of the
control block, and then takes lapb->lock under that lock, which adds

  lapb_list_lock --> &lapb->lock

to the cycle syzbot reports in lapb_connect_request().

Unlink the block and drop lapb_list_lock before waiting. Once the
block is unlinked, nothing can look it up and take a new reference.

Found by code inspection. With this patch alone, the syzbot
reproducers still report a cycle; the transmit change later in this
series removes it.

Fixes: b491e6a7391e ("net: lapb: Add locking to the lapb module")
Suggested-by: Willem de Bruijn <willemb@google.com>
Acked-by: Martin Schiller <ms@dev.tdt.de>
Signed-off-by: Yu Gao <SuperSkidder@qq.com>
---
 net/lapb/lapb_iface.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/net/lapb/lapb_iface.c b/net/lapb/lapb_iface.c
index 670e085..1af36fd 100644
--- a/net/lapb/lapb_iface.c
+++ b/net/lapb/lapb_iface.c
@@ -179,9 +179,11 @@ int lapb_unregister(struct net_device *dev)
 	if (!lapb)
 		goto out;
 	lapb_put(lapb);
+	__lapb_remove_cb(lapb);
+	write_unlock_bh(&lapb_list_lock);
 
 	/* Wait for other refs to "lapb" to drop */
-	while (refcount_read(&lapb->refcnt) > 2)
+	while (refcount_read(&lapb->refcnt) > 1)
 		usleep_range(1, 10);
 
 	spin_lock_bh(&lapb->lock);
@@ -197,10 +199,8 @@ int lapb_unregister(struct net_device *dev)
 	timer_delete_sync(&lapb->t1timer);
 	timer_delete_sync(&lapb->t2timer);
 
-	__lapb_remove_cb(lapb);
-
 	lapb_put(lapb);
-	rc = LAPB_OK;
+	return LAPB_OK;
 out:
 	write_unlock_bh(&lapb_list_lock);
 	return rc;

-- 
Git-157)


