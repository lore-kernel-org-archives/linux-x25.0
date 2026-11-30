Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040956;
	b=ZW/r2oozvNZNzTzhTkvEIWNmmyXFj1n61POfV/yUCtE71H8pfPEBBCxMiIs7NYyBcrab
	 8Iq2TTCQW8Olcu9YImL1qxx3Lk6Oexl+cacTVDw59siTcaFfjyyQnt7fVqBv1IZBtHCzp
	 KVZJsF5XaNG6yV3ITkRSfwx4dmNOiW4xOHWy0D4rzN0Jgog+X77B4+02iknfba0B8SDdb
	 KDTKxZ0MbBxdWKwyy4mfnWVHipxh0DjYN/gqCOCLqRPfP4stegDY/iA3HhKTJe8OJNnC1
	 NojPDp/n6/c53rOJG+HyPB+gRJR7Szlymelwtcg6l3ZR5nBL0Vd/akhciVcbKsrUbbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040956;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-OQ-MSGID:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=tUl1qLnricvWHSS/Fne2YkRZ7sWeG3+vk/fpJgDCGNY=;
	b=B3x6xaXbrPptbUK6De0WBwFUMHChw+wkwnaoP609E4azIedqenFq0RGG+qEBdjdR0Zes
	 WFQnXZxMY26IjA5wF+jBQBf6q8/eoDYMnEHFwbKIR1pOP5MEMvFfuDXjtbOGCyAsRhUqS
	 redEEOlTyxl98oisfEgySfkUHD5hEVIF/hMj2CKORkHjapIGOhBGegZE8tk4ZIGijp03i
	 J1UXvjdRfbH8V8aEgP1DP7Dlr9RT5aWbo/FYO/8tqJJWPGegtc9qaRRJp3zJdtR5X3mja
	 l2whon7TOBm8Y5teJCXr6M/czdl8/L1zLXKyjrUugJWK/qRUCiXZXZS65pourf5RUWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Jy3fbxOO;
	arc=none smtp.remote-ip=203.205.221.205
Received: from out203-205-221-205.mail.qq.com (out203-205-221-205.mail.qq.com [203.205.221.205])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD72606A320;
	Mon, 30 Nov 2026 12:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DD72606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=Jy3fbxOO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796040951; bh=tUl1qLnricvWHSS/Fne2YkRZ7sWeG3+vk/fpJgDCGNY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Jy3fbxOOVV08+tzyYV4Qmybq1CHZqyzBQSstDjC9uYACrkzWcvJ+A6liIePGDuEYO
	 E4ZHWnR9IRzXzQG+QQshMoW1AZ1JUJhtOjibdkeVyqOJVGS3l7V6HuU2vmjFN79R2Z
	 ykCZNZulOtW/U/7Ttny+Pr6cFciFeCtDS3f1ZLAE=
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([124.112.255.123])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 3EE06662; Mon, 30 Nov 2026 20:15:46 +0800
X-QQ-mid: xmsmtpt1796040948t2vlyuo7s
Message-ID: <tencent_BFB53B9AEE4AF90B99337798FB43DACAC506@qq.com>
X-QQ-XMAILINFO: NAuAIaytDrXpgUq5gNAxHD2Vn5AppwsBLgx4Kfgio+477Yb/L/qrkmrnMhQ8Ii
	 fskwxClnQpUyIvwnMH0dmdM9/h+nyL8c9wIoF9DAnlBNScNgYSdI94jBkAWFoiUbCRJ/n/QdSByo
	 FxknFiT3vRtfYqfepACM1XDFr9tEb2+xEGXLZYrlQAsyCAP2ZkFzrOk4LzAEPEjGCqGREB55758Y
	 jg25qoWNI0SKhTCVPyULv0bRk1SankyPRyTuyZkxXt228Yp1DauJnMTftnUYjsj6OUvEynfhpSjF
	 MopvdB/kCz4z+4LjlnyfZ4xq5nbj3dB3Uj8ssmNUZpJsM/d0NMWcKDUufZ1ZgI+kq0uZEAkp71Pg
	 OYya2lRoFOgmLINGBRCaTLrRKuv5J2X/rdYc3+Xt4grOvJMMtCNdc4lsV7jYYNPOz8vv1SGrJpmq
	 sffnrNLUqG4TXodKeNeaDc1FQeb1wPMcQbIbIr8ICN/0uxkb5/UH4hAj7mlpVyX6JHQZe6Ae4CfO
	 QKoTnbAImmAMGwhJLRLdd//W7XFuXU7B8ymfNPZI6FPhLREnmt1sKGwnRXVpWbkFsllgLaMFAYCV
	 BM4PnJEO+bPwt/2TTW0dC9LGGAhMSMobjWEZj1pmfLunvCnLj5GW+vXbeOh99zDrTjepgEM85/Bo
	 MOY/Be6yAf1evlnveVf7ct+PYCuJevOMkk9S66gjR1TZ0aUB7Ncrc3nNeYsldst3oQtaz7AbUQ/W
	 Ls8vljo2RDI1VLO1eyw6kubTNllFR5Y86GFUVLwCem9j23iPaPyfj80dwtOjVyCrqlUO94a3PDgj
	 P4YLn/BQ7vxblCEDUeTz2cCKg/Qrd14b8Ai0HfwEFtM0hAREJe9gLmJChikwpk4UJhomiD5YQ+3Z
	 xs8PR3/0ITrncVUP+rQVQRTDcmLgk0rPaJSbX9h6tHQYNmBQ0V1m6lb3ao45OnPiTzFsBQYoQ6zA
	 1N2m4yvndkyQqqHmCLEkSPckDRJpchdADp7tS5lTeCIWuOUTqutJP3Ho/drMPAQixSQ8J2VVUMJw
	 np4Pg4SsSj0vchG3uuhGUAsVm4WTGOP1a7rRypmF+z/DhNMIpdnpgsT2Z5y7gJz6Fkh5jAvg==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
Sender: superskidder@qq.com
From: Yu Gao <SuperSkidder@qq.com>
Date: Mon, 30 Nov 2026 20:14:47 +0800
Subject: [PATCH net v2 1/2] net: lapb: drop lapb_list_lock before waiting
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
Content-Transfer-Encoding: 7bit
X-OQ-MSGID: <20261130-lapb-unlock-v2-1-6b2e44e3f69a@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796040946; l=1634;
 i=SuperSkidder@qq.com; s=20261125; h=from:subject:message-id;
 bh=cfyzkgl9Dik53AdJnwC/+DZgK3X6mw4S0xHzK2n9w2Y=;
 b=NxtGgzzEkaLODKsDgodz05rXYI1XSevHleZeIRXljbsJY9BK4i7BByi99JR9wKC7pTA1T7q+S
 sc9UHjHYRvVCn8nqS7YskFx8djwn4Ogq/+pdMqhBOEzyG8DbW3B8+FP
X-Developer-Key: i=SuperSkidder@qq.com; a=ed25519;
 pk=HtDU+fHDhp/b7yb+opRFNaSEtNxybJRlJ2dM9BnxMwU=

lapb_unregister() sleeps in usleep_range() under
write_lock_bh(&lapb_list_lock) while waiting for other users of the
control block, and then takes lapb->lock under that lock, which adds

  lapb_list_lock --> &lapb->lock

to the cycle syzbot reports in lapb_connect_request().

Unlink the block and drop lapb_list_lock before waiting. Once the
block is unlinked, nothing can look it up and take a new reference.

Found by code inspection. With this patch alone, the syzbot
reproducers still report a cycle; the next patch removes it.

Fixes: b491e6a7391e ("net: lapb: Add locking to the lapb module")
Suggested-by: Willem de Bruijn <willemb@google.com>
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

