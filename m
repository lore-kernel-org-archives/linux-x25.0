Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608217;
	b=dOYSSUSXK2cIgKmBoTsXP7WzvSvNXD9fwrdisjnJLTIuJSC5fXVgIESGUdgiXY7NctZd
	 Gvkv+oAVZhnm9VLtAu6EbRfwhbBPb4mUnboTN/EOMur477y6/XdOuMD5k4P3rZXVe38Ze
	 3SndGrQdA0ddUdE0847xwaI25bwLTmAzMXqBH0kWHNdRmQiUzWd8nuKMfLMqc+DfBg31H
	 K4yrn00TCoxPrNyqT4vUecBRAZgwgKleV3W3cj5nN7BPAANN5Oss6vPRwFGAxNep1qqkv
	 xadaHWeV7TMWuYjhLgFADDDiLneKtidSvud0qAjtLPOLqMdc+mXsIJUIUDqBfQkQXhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608217;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qefKvmSM1DIdfXIH9jZnM66FwBTNpeeHzpTLWR88b+o=;
	b=VUmcUjXoFPgTIgTbjlkzT1/jXfy9zlMaW946DkEPZjSrDVpoVXn8abaTICRGvWrRbKge
	 f7AcB9DtFqZ5zr4AakUHYPIsZACdjCa58keFpq6PYWiMhNU/cF1OzmCUA0q8MvJu1kZhZ
	 V4p87VoVPWBLVYWdXAkR4+thGw3YUkEcKO0fLYwoKr1EpdhML66ahrAUz5vOINQ/bsFVY
	 HycxwA/L83YDcBpLmnyXmF6yUQ3IVZMmNi81odUNkWWlgE3UeoaiZtkIjHjsayb6fPYlq
	 xfY+esTFbHoTvPnociPYXrNgToWeJSTu8sbTA7ZrCby36eW/wYytufrpQNpw4jZPofQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=dGrjRCHL;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 603B8606A31F;
	Mon,  7 Dec 2026 01:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 603B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=dGrjRCHL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796608211; bh=qefKvmSM1DIdfXIH9jZnM66FwBTNpeeHzpTLWR88b+o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dGrjRCHL3JkQn7+X8t5NXZPk2Tu0zB8Ty2QWl/B59EPe2nA+I8WzzUeIKtNS6/3H8
	 Ckf8RhKit/a83cf9eDObX/FMbT3G/DK7vYu+nCiEzo2KmbCQtL0lljtyLIAsLgShi+
	 HxHPiTfxKmzMmRTumHBU4RiPoUzt0VO3o1jcFGQo=
Received: from localhost.localdomain ([124.112.248.24])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id C879F6A6; Mon, 07 Dec 2026 09:50:07 +0800
X-QQ-mid: xmsmtpt1796608207tn06rf2rx
Message-ID: <tencent_0611D918B7BD7B4B9ACA45953B80AE5D3906@qq.com>
X-QQ-XMAILINFO: MwoEXPhRg/2Gk8VpJ5dRaX/Fa8X8M/TWFpbXSX5J3jhz3bytqWX2+fuI0xJ3f6
	 dDRWgS9rdzJA5jgy8FqcVAK5dTjnX49czHm5IahIuC8L2dqtTRBxsWtgt9b0LEipHZPpTrZB6HFy
	 XMSXbH5cNp0d3tvi51S+eA1V5qRUq+hCdUKFpscMOcDZOdzQ8PDFAdUgG7F0g4IBodCbhWamftsd
	 f1J3nW5g61k7fH4jEnSmaLEnMxi24VjVDCoFUxxYD1tWdk6cTVT8t1R1lnsfg3hk064IgmAF7+MR
	 +8K5Nmqf1tCh6ZaoYGSy8RXMHkzEeEGezhUx3dtHhp9zItNy3eduly2f5REbqMtSD91vLpc7PoBV
	 /XUzlb7eTSuFbzD7VWeKdxZkfXksmR7BXhnUQzGVDjB5akXbadCT/vzTakkqld/Lgf5+77mRYgI9
	 NtsrjLPaTFb5htv8FglYHAUCEJKC91N9kPfZgGvrwP1e954etBl/7IzavhmK4lXLOlaskFOZIrKu
	 77lyJSPmS6j2iJbR+4SaShVCiC0/arPltA5zVs5t6ozbqvk3jkFL89OuWM7l4SUKaFy6PiEpsCvG
	 8Gj6Ies4tgGwqfgIcIrcjE/F1jCHDA7tmY0tfV2xbVRBHdWxG39qLtFHB+0Kyv0icUMjiFggbqFN
	 8TcM7hOY6iRpdi2BNjtDYPneBC4o3WTaRJxo/SvVJgCL+3iDeYvo00ZUFuwnQVPwrpgQOtmFq6V/
	 +GezLB4GtwGqW1Zbu2mytMY4waOhTh9qER3sl5TmofgS38Bxdp6fUvItzLQMxpeprpuzIBm7T2Mx
	 JJa8mXEMUWPnw6WF9lHCf4yknjpePgRJB9lX00Pv0BsU3jsNdimWhwxlqcn9XoojJPxfBof6fzoC
	 s0TD9GhXQmLkcbOkR7S2zB/dgjHtNxYLByBpUWRp4s+tHimWaRhBCmCFzI/P5puqBhQKbr0KXfkY
	 eQ+HGKLy7mO2B7TRizMc7pfvxqclTG3UpND7qS9cVVwQurT61BvedyvSo7guN3DdCT3hczitL5kU
	 F3cq4j2mKVx6di8UhcwBZnc55oObgr+6pzZRCNMS1hgvFylyzup0WBZt0pyb0=
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
Sender: superskidder@qq.com
From: Yu Gao <SuperSkidder@qq.com>
To: netdev@vger.kernel.org
Cc: Martin Schiller <ms@dev.tdt.de>,
	hdanton@sina.com,
	davem@davemloft.net,
	horms@kernel.org,
	xie.he.0141@gmail.com,
	andrew+netdev@lunn.ch,
	edumazet@kernel.org,
	corbet@lwn.net,
	willemb@google.com,
	linux-doc@vger.kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-x25@vger.kernel.org
Subject: Re: [PATCH net v3 2/3] net: lapbether: bound the receive queue
Date: Mon,  7 Dec 2026 09:50:06 +0800
X-OQ-MSGID: <20261207015007.22333-1-SuperSkidder@qq.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179649235448.3146.5216638636094775268@kernel.org>
References: <20261202-lapb-unlock-v3-v3-2-65b6ce65141b@qq.com> <179649235448.3146.5216638636094775268@kernel.org>
X-Mailing-List: linux-x25@vger.kernel.org
List-Id: <linux-x25.vger.kernel.org>
List-Post: <mailto:linux-x25@vger.kernel.org>
List-Help: <mailto:linux-x25+help@vger.kernel.org>
List-Subscribe: <mailto:linux-x25+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-x25+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-x25+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> - [Medium] The new limit check in lapbeth_rcv()
>   (drivers/net/wan/lapbether.c) runs before lapb_data_received() and...

Right. v4 moves the limit to where the indications are queued. A data
frame gets NET_RX_DROP there, so LAPB has processed N(R) by then and
only leaves the frame unacknowledged.

> - [Medium] The patch is titled 'bound the receive queue', but the bound
>   only applies to indications that start in lapbeth_rcv().

Right as well. In v4 every producer goes through the same function.
Connect and disconnect indications are not dropped there; one replaces
the ones at the tail of the queue that it makes irrelevant, which
bounds them too.

pw-bot: cr

