Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796608134;
	b=Ouc23y89yGpi+00rFN+laOzrPhe0E/yas9y3mEx/6vkCw/oZQx4ABOQmAaDrupG0yOS4
	 sbuk9PpQq/LKTEDmK4VmMTAmq5VtXGLBtuWGGY36f4Hcj3IC+m43ql++1sqGxaboQmOzz
	 aD/8KVfcrOW+/Dskx7mU7/Ww0K7M1Wbtw2TF0xyItnFtJd+HdSd4BlwQ/IsjMbUXFJnmB
	 dcmsNY3rvwN7PVc0f741FRnuhRKjiwzqUFDEvzHAM+ZOBd+qjUQjC5PQIb2ZlcKD/3Ahb
	 vPiNYuyWjio5+WA2M5x5Si2+efnkxsSN8no8Bdt/IvCZOVGlWpK2Xp5ff8g10UYWPfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608134;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=EGGxqEHs2hF+MVJJMEr/ZP+kOkovoUyWs5P06Ub83Yg=;
	b=gjn1Y+iHO3/bQIkK6UnNurvxRURMN3xawUoiGgAh6wKv7A5LeJo8UfXiun/L9HBjeCu9
	 qgSQsiCzXLUfkwykmY8Yxa+olGU3Uu8N4Oj/JyO2NEjLZ0fP4bMEG+xddyd+/XZsQoFwh
	 BxL3AZNNHe7qnpkz5LesZFIjoZHsG2zVWWR65NRvHGTZ//hvxV6TCyF2szx1jvnLwDPR0
	 pLpbrKWrtGNWPqHmbzDIvoAEUvZv8NqJs6YRNQQGTZJfJV+zEnh890p5WUsstSPh6SDM3
	 ybDC1yhNRlnD9te39vBYLzI0w2lQdygVyjtgiw/mAY2hBhvF71kV9Dz1hOTaHu/AyTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXbM3x+k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A1C606A334;
	Mon,  7 Dec 2026 01:48:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QXbM3x+k
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796608134;
	b=t3dFKd+5Jyh3dz5aGg7s4QiBYQsp3vMblJC8BoFJmZpcoIel4UZjtPiUwU7+6O3GMXmM
	 SR8uLxjzCK1zfvpVHfDkKklcWi5pF/VzL1icXiFrIg6ExZSDoyc/SrORrAEYHaGRLEmMR
	 qzG4fgt1w87Fj9H1Odo9fYl/LtWACdBMXlV8EZ0NUi+YZ2KEzg7b05CKC5qgx8Hadvk12
	 pqiiCno2CBdeDH/OYQCnuaMFJR9xSqy35r3z16JtQSf5Y0gQGE6RtXUZsJAwGE0Yj0EyH
	 6IHbyOdEGShkhbIojUZ6VXg9qXlk9tRh7F3z9xX9F3fBnYjpZncnGm0U5VEdr+y2p6g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796608134;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=EGGxqEHs2hF+MVJJMEr/ZP+kOkovoUyWs5P06Ub83Yg=;
	b=xZWcvQY9/Dj5TBamhLZaza8enwuHY07Uv59K5i4qqm0LR6GN5RUpezp/xwjGuru3Tw13
	 vqOAgcBvkMH5+GcdKLO7vN5lgl5XhwTLhne9sjP38AsQ6xwNn1WjS18WzBj1VpzIJ25YC
	 9cvVUCKmWSsnDjay3FDW7eXymJrXEg1i9wVl3+Fea7TeZm+H3NoAmwnj/iqWoa8iFl2ai
	 oWtCEa91XUAtW7wqNcEYuMw8wJ49u/ik/skGP/SakxcnsUiJmUYnvb4ZaojiyC5m23I8+
	 mnFNTj7Wfqoix8b4wO14fHGXBT1kAEVVvgUllihcZv4wan4naU4x/AC9R9vDKsCagDA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 782811F00936;
	Mon,  7 Dec 2026 01:48:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796608133;
	bh=EGGxqEHs2hF+MVJJMEr/ZP+kOkovoUyWs5P06Ub83Yg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=QXbM3x+kEgL6P4tgyNFdWbkpIdjCEWKge4DByzDZN89l4a/M31JcXBFDqi8SRtL+r
	 1uX0RcT+5q25C50EbxZVRVXdGI8cgN8NbLtlgDCUT3hygnuTYGOvsWBRbSi9I4Df+y
	 cyzRMz6vheir7VXHxDV6mSkpq958u3qWI/EarVJOuQ3bO1PLwGWL9qTxu9AsyogBc+
	 noTsvO03DGUlF9ux+fit4Ll9M3UPjO0cgc7Xzfv34vvjV+OLRNxxCgPw8lcXEmltnF
	 KFdoM/xEoMyKD7rEQpnxAEZJuei0pk3qhV/dUQra5ScCsHUh3WwYBXRdWfVDnoPF6N
	 XgJLufGxnOovg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C878150A38;
	Mon,  7 Dec 2026 01:48:52 +0000 (UTC)
From: Yu Gao via B4 Relay <devnull+SuperSkidder.qq.com@kernel.org>
Subject: [PATCH net v4 0/3] net: lapb: fix lock cycles between LAPB and
 lapbeth
Date: Sun, 06 Dec 2026 17:48:50 -0800
Message-Id: <20261206-lapb-unlock-v4-v4-0-f439202955d6@qq.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMQQrCMBBFr1Jm7UAMoaJXEReZyWijNS2ZtAild
 zfR5Xv8/zZQyVEULt0GWdaocUoV3KEDHnx6CMZQGayx/dGaHkc/Ey5pnPiFq0PH5nQ2HIg5QD3
 NWe7x8wteIUmB21/qQk/h0lJtRl4FKfvEQ1Nvr0Uy7PsXFMN+SZAAAAA=
X-Change-ID: 20261206-lapb-unlock-v4-4c0790cdbccd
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796608131; l=2488;
 i=SuperSkidder@qq.com; s=20261125; h=from:subject:message-id;
 bh=LHTP9GiEN0gK3t8wEk/xLGkm1H31HmV8EqohTUucOF0=;
 b=agbUPKsbRlq7saKQTr6aC/kePFUdaZMd0MxkgGAvdUYYxvq+f2MhXEhktvD9uC4Xipk6vKzMe
 DZOWH0u6KlJCtQzPv4aobbRtfrF2xF82u7SB/1mKDhPSmHScUTYMOdn
X-Developer-Key: i=SuperSkidder@qq.com; a=ed25519;
 pk=HtDU+fHDhp/b7yb+opRFNaSEtNxybJRlJ2dM9BnxMwU=
X-Endpoint-Received: by B4 Relay for SuperSkidder@qq.com/20261125 with
 auth_id=1634
X-Original-From: Yu Gao <SuperSkidder@qq.com>
Reply-To: SuperSkidder@qq.com

syzbot reports two lock cycles between LAPB and lapbeth. LAPB calls
the driver's transmit callback with lapb->lock held, and a lapbeth
device on a tunnel that routes back into a lapbeth device re-enters
LAPB from there.

Patch 1 stops lapb_unregister() from holding lapb_list_lock while it
waits, patch 2 bounds lapbeth's receive queue, and patch 3 passes
lapbeth's frames to the driver from a work item, without lapb->lock.

Tested in an arm64 VM with lockdep and KASAN, and with PREEMPT_RT
and KCSAN: the two syzbot reproducers, an X.25 call over two lapbeth
devices, ifup/ifdown under traffic, a lapbeth device looped back
through a gretap/MPLS route, and a SABM/DISC flood.

v4:
- send from a BH work item in LAPB instead of lapbeth's NAPI poll
  (Sashiko)
- defer only for lapbeth; hdlc_x25 cannot re-enter LAPB and is called
  as before (Sashiko)
- bound rx_queue where the indications are queued: refuse data frames,
  merge link state indications (Sashiko)
- Link to v3: https://lore.kernel.org/all/20261202-lapb-unlock-v3-v3-0-65b6ce65141b@qq.com/

v3:
- cap the TX FIFO and limit each drain (Sashiko, Martin)
- add patch 2: lapbeth's rx_queue has no limit; with only patch 3
  applied, a SABM/DISC flood grew slab by about 200 MB in 150 s
- fix the schedule_tx() wording and document the new API (Sashiko)
- add __releases() to the lapb_tx_unlock() prototype (Sashiko)
- Link to v2: https://lore.kernel.org/all/tencent_3E0B7A77095DABF2713232EE51F7A334BF07@qq.com/
  (patches: https://lore.kernel.org/all/tencent_BFB53B9AEE4AF90B99337798FB43DACAC506@qq.com/)

v2:
- fix the lock order in LAPB instead of lapbeth (Willem)
- Link to v1: https://lore.kernel.org/all/tencent_AD34C10B65771ADD86725F3221EE31778507@qq.com/

---
Yu Gao (3):
      net: lapb: drop lapb_list_lock before waiting for users
      net: lapbether: bound the receive queue
      net: lapb: don't transmit lapbeth frames under lapb->lock

 Documentation/networking/lapb-module.rst | 22 ++++++--
 drivers/net/wan/lapbether.c              | 64 +++++++++++++++++++----
 include/linux/lapb.h                     |  6 +++
 include/net/lapb.h                       |  9 ++++
 net/lapb/lapb_iface.c                    | 89 ++++++++++++++++++++++++++++----
 5 files changed, 167 insertions(+), 23 deletions(-)
---
base-commit: 8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
change-id: 20261206-lapb-unlock-v4-4c0790cdbccd

Best regards,
--  
Yu Gao <SuperSkidder@qq.com>


