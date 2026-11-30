Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024383;
	b=c9+wv4Pcvk2ZvD3RnZoTbH5NVO5iWsE3EeW1CYkg27VnvSDbaT2ND4IPHpfoaBCcKF1h
	 xrsvO2+xLZ00pIei1sRSNwm6x42OnzCSsLPY18G2lx52fZal+PVjg8QZaTcRWP9Z/gocd
	 o/fCHJaeEPu9R8speLbLB/r3v+8/Tf5lcxaIyb3b5k9fXv2OEUDahLpl9BSyw4KgK3sOt
	 sbhH3XNrt7tJFiYlGblnkqwDUgi0PbWBiU2ItyAGjtqrhVg6vuwaki0wnVmPLDtn4kiQO
	 hvPvCKKG4dvGVOTqW7Sr9LogY0Z/O0poyMcz7e4ifVc1NlyWQF589sQj/j0wK49JIvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024383;
	h=DMARC-Filter:DKIM-Signature:X-QQ-XMRINFO:X-QQ-XMAILINFO:From:To:Cc:
	 Subject:Mime-Version:Content-Type:Content-Transfer-Encoding:Date:
	 X-Priority:Message-ID:X-QQ-MIME:X-Mailer:X-QQ-Mailer:References:
	 In-Reply-To:X-QQ-mid;
	bh=5yWFHaqiFdAUHSOOLmT45upCo5y3vL7WuHr2j/my//Q=;
	b=1D0rWZVchzhkO18CF8hoifALH4YDk1OEPDzaSC7egMV2qvpV+ziCxmlLi1J+pZAUUhOi
	 w2JJIy5yzoXRa/L7iUqI4BE2q3VyYh/qZaGSMnzd4kiNqCMDZEZ/zheffs5JqimWnUpIv
	 asjg8Tx3A787LVFl6gibPE3olbM5QJMaiB681Vi6s3MBPskbyvtnLrB5ebb1Z+/FB2f73
	 YtkwCiUlejUAzyfcUV2FEsmBdgKUp9NGinzJwJYzL3y2CHNMmEWPjba9DSQK9I7WQ7144
	 9KJVBOeWNyDJJgrNx8NTxi/HQz8m6059BV4zIilTLimAY4ZvvyP4Zu9kLsNW6wCdFzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=XfEyhSmG;
	arc=none smtp.remote-ip=203.205.221.205
Received: from out203-205-221-205.mail.qq.com (out203-205-221-205.mail.qq.com [203.205.221.205])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F2C2606A31C;
	Mon, 30 Nov 2026 07:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F2C2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=XfEyhSmG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796024371; bh=5yWFHaqiFdAUHSOOLmT45upCo5y3vL7WuHr2j/my//Q=;
	h=From:To:Cc:Subject:Date:References:In-Reply-To;
	b=XfEyhSmG+HQEcD/L05oVgbwAewEYfDpX8w3a/WOxQkckRZuqKTcWGXuDrhHVBoUyK
	 vYDSnQVyAsJctYypRBks22GR4+K6ItW3zrSxPlEBHo28+DYkXoLC3dyY79ux2HNfqR
	 z3TXfdrxc7kTRXL7vgGph8dnCzltVq0tiBIGvYgk=
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-XMAILINFO: OL8zF8Nz2fr06HBS30VprutWdKfw26d+dZtIRIT3KB3xhnlun2vR35kRL4Jjuq
	 XhAETsnlt/zQsDNWz1YwhKH4umAhb1FlXIjRE9WlZLdsdT+V4xTZfWHWw3sRcZhIkvdmQACv9huR4
	 2eJjfBbdgJoQsWuYJqyF0xGWZFhDzyxdjdmJ6DvP04a00Z3S6YgrAkmU772n2H7d96os2UkXdV7Fu
	 BurrT8c2X8WvyksMIZL5KNB3pEgkkdzxrHeLW4m6m7gd6ur0CJS6L1v8DmFdU4rFtTuvWXLJlGKNm
	 4hiOEIUCW+g8diVdH7An0QCSnCQUpBfPrHOry9daL4NYnRAQx2Oj9Rw/0qTEen9RVjAFbdEP4sucp
	 D2FgCf1HWjmBgZQWE8HPhTskhXcnjE8XM22v1hbuseanKSBFyrr75n/IZ1ZmBlJO20g4TwResFYEt
	 lAtzLiTfcqCFQmSqeSW4QIpMkPfIkGIHg32G4EhWZ1jHb4HA96C0n65ZZPAY9yLMlqypmslZjcH6p
	 zDNO8D7drTKYO1CB79oEW+4QoQcrEvLoQxoT7vhARkMhrSvNQ6Tkd05V1Cq4rV+GMbw6IksIvtZdP
	 eeDAS1GZoUOnCEIWXP+6WDAW/zODZzEr5obXgOR9C6HPpJNiiTxykbgDIPkO5HNsT7BDkySlJzt5x
	 akzmF7DhhzhdAC4IfVrRY2/IONQZ+pHatdIkA5/l/7pgEb6FJh3qh3wouMBZDkikQg6TSWxgwu8NH
	 nrB2bBX4Dp2jUOOuhNg6DrYbudfHNAoWoo9hGAk7RX8lBAG+/vSHoYYBdKbaT2k/GPL1WekWY/wn3
	 rLd4+cN72jau/oHqs07XHqkARdFD96UIsX6BmjPiyJaHyFyB4n0rEu2NHkyZ5nqcvlZXVeF6Tk6Yy
	 HCfFyEKFoNJnj3CJYLJqSoUjSqzOXa1zfWFpMRtOMmHK4qPHoT/r52E8ZDjyk3jxF9E1tKLZB7qGr
	 RoMJFoWpWAbCtbvkXJG3xPw3eEUPQT6x5Dokv3mPVSUWz6LaBmOV8glzoADRtz/2BwczpawWss7vt
	 BAoIT0/nj1bjP0TYvA6beuniZY6QG6dK3llJFO1tdQmV3Oa0CdZfMdK3bjRNkW7c1Pns4pMZA+EOV
	 UAErfzSMJOoJDh3Vpg3BvRQzO62zLMHBNwWJfidZrI/AmA==
From: "=?utf-8?B?U3VwZXJTa2lkZGVy?=" <superskidder@qq.com>
To: "=?utf-8?B?TWFydGluIFNjaGlsbGVy?=" <ms@dev.tdt.de>, "=?utf-8?B?d2lsbGVtYg==?=" <willemb@google.com>
Cc: "=?utf-8?B?WXUgR2Fv?=" <SuperSkidder@qq.com>, "=?utf-8?B?bmV0ZGV2?=" <netdev@vger.kernel.org>, "=?utf-8?B?bGludXgteDI1?=" <linux-x25@vger.kernel.org>, "=?utf-8?B?QW5kcmV3IEx1bm4=?=" <andrew+netdev@lunn.ch>, "=?utf-8?B?RGF2aWQgUyAuIE1pbGxlcg==?=" <davem@davemloft.net>, "=?utf-8?B?RXJpYyBEdW1hemV0?=" <edumazet@kernel.org>, "=?utf-8?B?SmFrdWIgS2ljaW5za2k=?=" <kuba@kernel.org>, "=?utf-8?B?UGFvbG8gQWJlbmk=?=" <pabeni@redhat.com>, "=?utf-8?B?WGllIEhl?=" <xie.he.0141@gmail.com>, "=?utf-8?B?SGlsbGYgRGFudG9u?=" <hdanton@sina.com>, "=?utf-8?B?c3l6Ym90KzA1OWEyNzk1YWQ0Y2ZmMmEyNjk1?=" <syzbot+059a2795ad4cff2a2695@syzkaller.appspotmail.com>, "=?utf-8?B?c3l6Ym90KzgzMjg1NzNlNGQwNTE0MzkyNDcx?=" <syzbot+8328573e4d0514392471@syzkaller.appspotmail.com>
Subject: Re: [PATCH net 0/2] net: lapbether: fix lock cycles reported by syzbot
X-Mailing-List: linux-x25@vger.kernel.org
List-Id: <linux-x25.vger.kernel.org>
List-Post: <mailto:linux-x25@vger.kernel.org>
List-Help: <mailto:linux-x25+help@vger.kernel.org>
List-Subscribe: <mailto:linux-x25+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-x25+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-x25+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: base64
Date: Mon, 30 Nov 2026 15:39:29 +0800
X-Priority: 3
Message-ID: <tencent_D41C808C8ABBDB7D28EDE6A2CF1D4A97B705@qq.com>
X-QQ-MIME: TCMime 1.0 by Tencent
X-Mailer: QQMail 2.x
X-QQ-Mailer: QQMail 2.x
References: <tencent_AD34C10B65771ADD86725F3221EE31778507@qq.com>
 <willemb.1ecc71273e778@google.com>
	<b6f6ff77acd2ea23efc7dc9bae0a3f77@dev.tdt.de>
In-Reply-To: <b6f6ff77acd2ea23efc7dc9bae0a3f77@dev.tdt.de>
X-QQ-mid: xmsezc57-0t1796024369tc6nlwhbu

T24gTW9uLCAzMCBOb3YgMjAyNiAwODowMTo0OCArMDEwMCwgTWFydGluIFNjaGlsbGVyIHdy
b3RlOgo+IFl1LCB3b3VsZCB5b3UgbGlrZSB0byByZXdvcmsgaXQgYXQgdGhlIExBUEIgbGV2
ZWwgYWxvbmcgdGhlc2UgbGluZXM/Cj4gSSdtIGhhcHB5IHRvIHJldmlldyBpdCBhbmQgdG8g
dGVzdCBpdCB3aXRoIFguMjUgb24gdG9wLgoKWWVzLCBJJ20gd29ya2luZyBvbiBhIGZpeCBp
biBMQVBCIGFzIFdpbGxlbSBzdWdnZXN0ZWQuIFRoYW5rcyBmb3Igb2ZmZXJpbmcgdG8gdGVz
dCBpdCB3aXRoIFguMjUu

