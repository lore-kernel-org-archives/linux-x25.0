Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040960;
	b=owYrCkNemLFfqeqpSPNMB+tMl4YwAgnAGZs3CgAYpTaeFu9cdag3ELfrET3Yw5TMotZ+
	 8PzHumtLJrals7JvMsaSOPbl3DPAToPc6AtNSh2GLntvSkNXL9y2CNR9S6SApllxuyZY6
	 e3SKvRyeNnjbrDGX9mIU5TSNz6h73U77VZHC4o4p0KLxvdkdRQGeP6mgf056DIbsy/ccx
	 lV0JMsPjC9DAjZvXqhZGBeoC/jFFT6xYUzXnaRsfvE8Qg04QxifZO+LOmAFc4rfGAndgN
	 EimYC1xI4S2+glxK/6lIYoYL99O6BXyPeUt6s+0WHTPPOhcbPisKlW82PPgUJRTQwuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040960;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:From:Subject:Date:X-OQ-MSGID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JRGDK7V3DelC9XBYulouqwGfRkAURltbtBVHGWk/sT0=;
	b=Zd7nuEI3LraJg7O3rGQQ9d5uppLxgDWJdkuVdjJWGtMSYzJvmBAFjgrlBF79GaeYi5fg
	 JnmNuN7BflD2QgEcgwSIvLLK6iGpCt3PoD5cO/yD7/9gdMMibQT+48BZwjwwEL7kSUKpX
	 7TZ+9RaHBQvW6pRAPQBmFyF9Y5VyXcm6ukJay7G1SkC7q5uS9dJy4lJdo7mUr57sfStIK
	 KCxfw012PZtJlwnw1kZkhtSiL3rHiIjFD4Q1xWORHpCxVZFIHe1024z4uah41Fpxe/1Xf
	 K1Y9Go9lUoYjOSSCjENsLgZE5aLQgo9bxTTZpJaPeGqpyh+zZlm95ji5yHakii5WBLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=JA0lg7mr;
	arc=none smtp.remote-ip=162.62.57.49
Received: from out162-62-57-49.mail.qq.com (out162-62-57-49.mail.qq.com [162.62.57.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B9A606A320;
	Mon, 30 Nov 2026 12:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B9A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=JA0lg7mr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796040949; bh=JRGDK7V3DelC9XBYulouqwGfRkAURltbtBVHGWk/sT0=;
	h=From:Subject:Date:To:Cc;
	b=JA0lg7mrUzN8jpzcc23uJQFRNXqPl4U0ilzGvVvwnNJVozGXeaGfbszyaGbySag2M
	 sEmHdPpW41yVqDEHt9RL1SVc06nVLp7zgKGc9TvRFL6M9YQkd0RvuI//YfqKshJZj2
	 K1E+aTKzoCdUyd5mGYvjIDbsqxNfW49UfzEmp+bU=
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([124.112.255.123])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 3EE06662; Mon, 30 Nov 2026 20:15:46 +0800
X-QQ-mid: xmsmtpt1796040946ty048oh12
Message-ID: <tencent_3E0B7A77095DABF2713232EE51F7A334BF07@qq.com>
X-QQ-XMAILINFO: MpYZqmNm/7vMYywjlMel1PTGc2cOJ1oAlM6Tw+DfDtKJh19Po41a/PLbHa2ono
	 45IELQzXBbelpYe5KPUurXS4sPWFWQH45kJBAR97YyEymZbOHG4GRkkzY2vX899Fe4U1PBP0DW6z
	 ub7TNYFAXw7OiUA0yVrDhsQiU8mdDfCfeD0xY1hlyx8yNOMlPsXc8wpXSnVE+SxFBHGjLTmZB35A
	 zkllGo3FBPluuYXIGKi+itsGJldG1e3BGmVqyf8h3WX+oSecew8il0tYuy6JTSVp2x4sRYhWcRA5
	 cllXS5aGeICpSXGFKVQKTPTg/qLpXi7W1PCdYDWJN7vnLjflsYlt2zedKi2b0vgkXnjuvR9H5eRD
	 B0+FQ0c9rK8fFagKcLob74C86BMwj7g7ckcTi8v0qG8KbJR+vuDndnUhC30dp8Ikr8lP5hUKzgQC
	 Wl9wtMJnduzqJYVxYfGXdKxdNNfUXorDTFlLuaQ0VW687kr1xo0Wgx6oCuYxsXF6MEpXdZhUj9pY
	 sVp2OdxpmjpBXHW7UeicnMbOXVcsDbPmiMl8zt6avhfa4Sa2xmQ2hzlzFzBYsIBLQlDFS4h22nTy
	 ybd+TwXLiBBb2mKFZqpN1U3bgb6Ro7KTizGl+fHprBLowFUAy/E6cNmM6pJE7ZONUW0NkxXoq8b2
	 W1ZBQfMDX72ztFcd83Y5GIZGs2Yli/4Hi0WOPnvZQx0DVvqpoU1LcNTdMUYW4x5RyrHkDfG8PS3D
	 5PX9CWW4fqpfZLgE1GeprxRe9AfbHUxWk+Xuv5NbiyJgmWTbc8XUUko2Rb1I+1xcTZY6sj/BwV23
	 7IcO5c1lCB3O4lTDBKppAQ7eHhSoso5U0YXFgrNoQJKYqpEFXJ0RAcOHgfskdf4aHa8+69MjWPnT
	 Y72TVwEZQ6ExieDcIobBIPqNCNmAFIlaN6DQfkmYHcPodgLrpjF7516QpH6PXrGLdJZ3HDIYYxj+
	 URlNoHKSj9Ql7dmWXQ6hk4zlYt5MIh5SdT+OfpqC9qDPjPMhoh1/LubDioovGakhXwcigsnnIA3E
	 WAAyEUNuV36+RwWPh1GVJKLEHk3OHc85NT2CHy3Pcc0aSYxU5nrTZUIpeYKEDY+KaJZyJqNE/6Te
	 OCyGfcyNqhQfPBn3BTFvpSg+Rp8YxzPUjnmdmqxJnyfGIbdf2K2q7DESGf9A==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
Sender: superskidder@qq.com
From: Yu Gao <SuperSkidder@qq.com>
Subject: [PATCH net v2 0/2] net: lapb: don't call the driver with LAPB
 locks held
Date: Mon, 30 Nov 2026 20:14:46 +0800
X-OQ-MSGID: <20261130-lapb-unlock-v2-0-6b2e44e3f69a@qq.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMQQ7CMAwEv1L5TKQkRVD4CuLgpIYaSlrZKUKq+
 ncSOM5od1ZQEiaFc7OC0JuVp1TA7xqIA6Y7Ge4Lg7f+4FxrzYhzMEsap/g04eR639lu3x4RymM
 WuvHnV7tAogzXv9QlPCjm2qmzgEomCKY4VPVCzSSwbV/9fPHsjQAAAA==
X-Change-ID: 20261130-lapb-unlock-b91d2808437a
To: Martin Schiller <ms@dev.tdt.de>, netdev@vger.kernel.org
Cc: syzbot+8328573e4d0514392471@syzkaller.appspotmail.com, 
 Eric Dumazet <edumazet@kernel.org>, Simon Horman <horms@kernel.org>, 
 linux-x25@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, 
 "David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, Hillf Danton <hdanton@sina.com>, 
 Willem de Bruijn <willemb@google.com>, Xie He <xie.he.0141@gmail.com>, 
 syzbot+059a2795ad4cff2a2695@syzkaller.appspotmail.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796040946; l=1205;
 i=SuperSkidder@qq.com; s=20261125; h=from:subject:message-id;
 bh=HZoWgaMX21pQ8W6IdyZ/G2wYLQcLmVk6kjEg9q0llFQ=;
 b=b0cTTMhAgB+wuP+beedS9m76zjaw6qKiH3XJpdcJ9I5bzExFiaLG5jVMnr+GBjbXpYdxTO0Pn
 cQn8k71tjzQB3gTwCxTjF4SsX6p3ZSQw4vcPECKi2x/OXAj/9jybnQw
X-Developer-Key: i=SuperSkidder@qq.com; a=ed25519;
 pk=HtDU+fHDhp/b7yb+opRFNaSEtNxybJRlJ2dM9BnxMwU=

syzbot reports two lock cycles between LAPB and lapbeth. LAPB calls
the driver's transmit callback with lapb->lock held, and a lapbeth
device on a tunnel that routes back into a lapbeth device re-enters
LAPB from there.

v1 worked around this in lapbeth. As Willem suggested, this version
fixes it in LAPB instead: patch 1 stops lapb_unregister() from holding
lapb_list_lock while it waits, and patch 2 sends frames after
lapb->lock is dropped.

v2:
- fix the lock order in LAPB instead of lapbeth
- Link to v1: https://lore.kernel.org/all/tencent_AD34C10B65771ADD86725F3221EE31778507@qq.com/

---
Yu Gao (2):
      net: lapb: drop lapb_list_lock before waiting for users
      net: lapb: transmit frames outside the protocol lock

 drivers/net/wan/lapbether.c |  10 +++++
 include/linux/lapb.h        |   3 ++
 include/net/lapb.h          |   6 +++
 net/lapb/lapb_iface.c       | 102 +++++++++++++++++++++++++++++++++++++-------
 net/lapb/lapb_timer.c       |   4 +-
 5 files changed, 107 insertions(+), 18 deletions(-)
---
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
change-id: 20261130-lapb-unlock-b91d2808437a

Best regards,
--  
Yu Gao <SuperSkidder@qq.com>

