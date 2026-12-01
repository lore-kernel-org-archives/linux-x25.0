Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.198.224.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132425;
	b=O6OGGhA6ApxlO4B+S3x9A9QJgihug0RSWzg8cOC3bgQvBwMEaUveW0c6x4dXqbCj1xSo
	 m4shWUJS+chUYfzSlftRxPqWpQys8tWDZfi7+neCPhXGjXH/qBsWMAFbE48uRxFEHPPnw
	 SYzgZtBDpW8+XadgXqRROvKj4RgUlj6CKDEskhWShOAsM0gyjjV1DsnumXUqDv3lZEbHm
	 emJkvxadrhLZQjk23k9KMsSANJCJfXVDZnv48+ZtRaDUcQF4+DRxONQNT2tz9QhBetE5Z
	 3Ew7ED6iW/eilRS1gKs1ryn3EmKxrRd39dzMToOoSOjmc1iedU/gyPxlQMS0gpXhm4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132425;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Date:
	 From:To:Cc:Subject:Organization:In-Reply-To:References:Message-ID:
	 X-Sender:User-Agent:X-Spam-Status:X-Spam-Checker-Version:X-purgate:
	 X-purgate-ID:X-purgate-type;
	bh=xpAx3h2mwU2j4GW9dIxz7pSCRRBdLRl9X46ZL4Vfgkg=;
	b=mD4uRYuhKdfbaeCjS37cwEcDNxgjBeT3No8EphyvKzbEXUbhMEnN8CQ1xgnw+owhPQXc
	 1Mqso9GBGUEUSic4m8Myc0qvvOKasJ2smCi8BNcUxD5iOukwfEigSc0pQPLFufSD9jklk
	 HGgk5KDE8B2RE42Vsl43gijy6j2g83L5QROGeK46qOBJDAtBr1HikHqRGXQ2ys0o356kV
	 Y+rYTwl32zvswZc8nWVYwmkcUN6ZO5ScjcR3eJTY6ooMCISW8USjj4fm+4m6d5pL0ref7
	 WMl5kQZVAlQNPo+IbcetX6gj9o7judbL0dw6n3LG6iKANHRuDgLMrV6Q/2iygUrJZ1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=resw9CDc;
	arc=none smtp.remote-ip=91.198.224.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [91.198.224.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8318606A33C;
	Tue,  1 Dec 2026 13:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8318606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=resw9CDc
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.92)
	(envelope-from <prvs=6809d4f748=ms@dev.tdt.de>)
	id 1xYO5l-004WBE-2l; Tue, 01 Dec 2026 14:40:21 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.92)
	(envelope-from <ms@dev.tdt.de>)
	id 1xYO5k-002lbQ-Ac; Tue, 01 Dec 2026 14:40:20 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1796132419;
	bh=xpAx3h2mwU2j4GW9dIxz7pSCRRBdLRl9X46ZL4Vfgkg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=resw9CDc+y10HXDVQM69yNh9Q/mGHYAfTBNBrdjdCuqrDKOPQ+ATLxNzJAIf2Fjyw
	 8K0c0JlFxjDy6TawcIkSAW9jJ9BFncBK2omgq10X6C43J0tUofI89CmNAlhLXwK3mN
	 hOeqFKxe3PcCh0672u2Oq2eUxzwy55JxFbPsZYc6MidgM/czD0vRemCCz6j8Tp+goE
	 KcsryiwVpc5Gdfm6oz6z0TEqj4nHjrdVNdrZM6be4NB5U9iE4KRtFDmGVQBs5eJc62
	 3vW+PS1LtLHVyB2cPb6QwiHO+cvR/eILw3eXSLgmGRSjZbGcQuGADGasFTKn+rqzea
	 ZwUzDm/SK04Zw==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id B6ABE240042;
	Tue,  1 Dec 2026 14:40:19 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id A5593240040;
	Tue,  1 Dec 2026 14:40:19 +0100 (CET)
Received: from mail.dev.tdt.de (localhost [IPv6:::1])
	by mail.dev.tdt.de (Postfix) with ESMTP id 72C3A2B3A5;
	Tue,  1 Dec 2026 14:40:19 +0100 (CET)
X-Mailing-List: linux-x25@vger.kernel.org
List-Id: <linux-x25.vger.kernel.org>
List-Post: <mailto:linux-x25@vger.kernel.org>
List-Help: <mailto:linux-x25+help@vger.kernel.org>
List-Subscribe: <mailto:linux-x25+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-x25+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-x25+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Date: Tue, 1 Dec 2026 14:40:19 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
To: SuperSkidder@qq.com
Cc: netdev@vger.kernel.org,
	syzbot+8328573e4d0514392471@syzkaller.appspotmail.com,
	edumazet@kernel.org, horms@kernel.org, linux-x25@vger.kernel.org,
	pabeni@redhat.com, davem@davemloft.net, kuba@kernel.org,
	andrew+netdev@lunn.ch, hdanton@sina.com, willemb@google.com,
	xie.he.0141@gmail.com,
	syzbot+059a2795ad4cff2a2695@syzkaller.appspotmail.com,
	netdev-bot+sashiko@kernel.org
Subject: Re: [PATCH net v2 2/2] net: lapb: transmit frames outside the
 protocol lock
Organization: TDT AG
In-Reply-To: <179612987367.3146.17593233623166891863@kernel.org>
References: <tencent_13BADC934C9BDBCE7D204DEAA2DC1D403705@qq.com>
 <179612987367.3146.17593233623166891863@kernel.org>
Message-ID: <f410efd2445c8073998972436082f102@dev.tdt.de>
X-Sender: ms@dev.tdt.de
User-Agent: Roundcube Webmail/1.3.17
X-purgate: clean
X-purgate-ID: 151534::1796132420-CCF6CE18-EF0415C6/0/0
X-purgate-type: clean

On Tue, 01 Dec 2026 13:57:53 +0100, netdev-bot wrote:
> - [Medium] The patch adds lapb->tx_queue, a transmit FIFO with no length
>   limit, and drains it in a loop with no quota.

I agree, and I'd like to see this one addressed in a v3: the drain
should stop after a budget and reschedule itself, and tx_queue should
get a limit. Before this patch, each producer paid for its own
dev_queue_xmit(), and the lower device's qdisc bounded the backlog.
The three Low points look valid to me as well.

Apart from that, the direction looks right, and with the series on top
of the pending x25_kill_by_neigh() fix, an X.25 end-to-end test over two
lapbether devices on a veth pair passes with lockdep and without
warnings, including "ip link set lapb0 down".

For v3: the cover letter and the patches were again not threaded
together, as the mail server replaces the Message-IDs. Sending through
b4's web submission endpoint avoids that.

pw-bot: changes-requested
