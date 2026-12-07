Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796608134;
	b=zPyQluMeVpZ2Z9UVZOos8HJqZAMphPph7ZKfTfwzqIDO5sA02mPk6A38lYciK7W7S0ON
	 4iQ9y21y5XuIf3SXM2m735Vnz54XBjAcvwUzt06lYMCWMaynNjdebU+UYXbVf/J628saz
	 WObPWb3CqfGJ4tidBIxQBAT7YRzeZDT/045fuF7HkFkGYpRaN4LuuqbZiWttdNT0vtvQ1
	 C/nQajvkaH5nlmZuLgqgJUAJZ/uqog/8Grtv3rwCXyzaKe07AvsLRCCsRGLAuqdGFlCXk
	 /wNe9SOVAxKNnBSX328ezmIZgJgRvwFmWQ9yn4Qjh90/2K+ZqQZA/YVSmTSqipE6Vtw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608134;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hfpckTPvsGtwDHazmUD1zMYG/AFGgjFnRhPRP057kg8=;
	b=r00dIXITqf/qdueMxlAlqTYdkAYs+wjpDTAgoleaQSSDATd03WhaPBmamznrOxPKGYWc
	 Cnr7dzeAL5bNwroYpoUlAspOyAFKxuNWJGQCzec9vk8+Hx+OjeYY+kVXvGLnQ+P49KydY
	 LrPOGLGAUOckMXeMRPljxBvbsR0XLona+zdHrTjiIHGlBD6sWpWwmAqwaIFCQgJpr3TEc
	 vCTmdGU8LKJ4dxyBNYaOYt27NHD9PyuNy6tMNFrriFn56uQ8LZsqLgkv2o/iNPFhE+Wnr
	 m0nIXFxSHVGkYaJD0gmv7xtxra3Wyx53obiZjjBdK330SfQTAvf7HQkNMb8161v6ffA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=neHQ42Mq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B0B4606A336;
	Mon,  7 Dec 2026 01:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=neHQ42Mq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796608134;
	b=IeWT1q/EDZ3BvFB1kdpgIs4vUjOH7vybIQmxpW/4lq04F8FrmhkDPVgwcwjhNpMHaina
	 q1otfEbwyBtm9N9jQAII9fJeSjJs56dvtaYUVoyrhihSp4F6MK4lhMhrjcXv3nscdHva3
	 bres/ogB7tUlb8cAVaZxNtDpzXv9/OWs2uAgBeAuTscOkxn+jsRmKpO+0Mm9vHR6mN59f
	 FLofDMQyPe40zhdEjPf6kkFIPJqaYeI0AFgSkRLZV4sMduMbHRqEX25I2HdTtQLkQN/SD
	 lxXtV39RZArcGc9ZphHODaEkrJBu9nKynjbdhgRyqpoeIMTvpOtG7CvQLh1jzlNDKcg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796608134;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hfpckTPvsGtwDHazmUD1zMYG/AFGgjFnRhPRP057kg8=;
	b=qCZ5zQSdux5Qs9nDDs7iX8rgUIUwhxQOeEfSmfwGxI9UEZeoTr3arBlrSXkyFejyc/ti
	 UnHjSfHVPebX606/T/6kK7Nkn9XwJcnUtajkhngTCFheuZ6YMcRBbAwtBAk4H35Nxlgmj
	 Fh9ukH0CTCAh0i7q88oJprV16aW5+kSvcT3CjoupbERuGSKGYG2VRPzeoBKXSkMgIKOqU
	 oK3sfS6guDyolL5Mc75N8dEW+JP/8kW4cZURCIXnECkl709J1fKR78JhAX5GHIxLah/hn
	 iiaYNmd/mliStTbNT57X48w5olwHRvh1EFDbynWgToJitwx53v3xZW1PT7JHxV6sLtQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CD2E61F00A07;
	Mon,  7 Dec 2026 01:48:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796608134;
	bh=hfpckTPvsGtwDHazmUD1zMYG/AFGgjFnRhPRP057kg8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=neHQ42Mq0uLxOUXrbNBPndtoXjSMHdqfL6VsTLUDn4lK8qb6jxaXfg0hcS5dyLjuX
	 jdESbdWnPNoVCinsOUnim1P2LCsYSYRR7SB/BMY6LB2eEhCpBaX7Hk2KlmhAWHWi0L
	 3nIVG1cF2VIQ5v4QYCneh2dJpzEryY2xFgsnjNz9vyYiDIU9LAEECtWIoE6MIoWVoa
	 Kl7KyKCVmcU9bPty5pZKIaT9dLJs9t19SOan/iKrk8RgsOh63q3EoXAhICFiuydEH1
	 f906wd5kTbgJZH2Z/giW1vb0b4Z78ks0SDLxJxaM8q/ktI944XHpMKXuep+LA8YFFk
	 c+ePNADiZV6RA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 558FF50A2F;
	Mon,  7 Dec 2026 01:48:53 +0000 (UTC)
From: Yu Gao via B4 Relay <devnull+SuperSkidder.qq.com@kernel.org>
Date: Sun, 06 Dec 2026 17:48:51 -0800
Subject: [PATCH net v4 1/3] net: lapb: drop lapb_list_lock before waiting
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
Message-Id: <20261206-lapb-unlock-v4-v4-1-f439202955d6@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796608131; l=1708;
 i=SuperSkidder@qq.com; s=20261125; h=from:subject:message-id;
 bh=99pwjyUTomguINlWJ2PzpiZyACtjMT1Oh/LGrIoSB+0=;
 b=sx6FX3w3GKUb2tw0kuX2UUIby7V4t8T8p2L4ogMzJPBntytJ6FPmD54c2NiEkjqlw2b4U/plk
 CBvgKY+x80dBoZaNsBdHqrQQ9cN6AkwaR5Hr1St394p/adtIvqBlyf3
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
index 670e0859a..1af36fd50 100644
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


