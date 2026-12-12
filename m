Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.198.224.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797056418;
	b=QRA/3HICzoi9QXipCIvu+LlJAQbmUP6lc1WPqrxcNWt0lN+zDy3nyWBhuDwTzx74/ipl
	 +LFmxNQU20dnOan31V0q1iNfphD3RaErLsADmHnx2QL1Ppx4YrzzN0A9VNb0JRYgyuTQ4
	 e2LuvkmadJM5dWoyAu60vHUH4xGqESMuHd/9EXpO7hQjoWXwQyRRLy9HDDw52Okp0jVIN
	 6CLWEhxbPIjTwkrdlMsEkTueYwc9ETvWnkaZc96PsORqzPaswhWJo9lJug3K9DTN7KNWT
	 V+n7O0Ihkapmpy9hyjUqioUzpjGF/7IteFypNKg2Z9PON7aapk9wk+nduSf3uZO3tbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797056418;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Date:
	 From:To:Cc:Subject:Organization:In-Reply-To:References:Message-ID:
	 X-Sender:User-Agent:X-Spam-Status:X-Spam-Checker-Version:
	 X-purgate-type:X-purgate-ID:X-purgate;
	bh=DfMC+cS6nWkvo96bKJuc5+y8d3WdjOtNeyLa5fL2MDY=;
	b=dkSLpvTVyya5K8KQ8FcwxjoAOJFO6I1LdoflZyro3PmOUaZb5ZmelTLCStFtEy9tuQ/m
	 AbPy2hiklDCjzFglyo+8NlTe0IlXwPeh4DEKyeT4QwUBHoipKeclkBMKgC9jQabTE9Ce0
	 I00htBdWtHUPe3J5Oth0996wNMjW2M4W5wWkvWAxSqYA0heqahOvrI9TTczPLbc9LoMLX
	 N5FLZS2d9luv9LQb5WCNu4I3w1uYBV3GzSHLhIS+qsFhpAkA6pPGroeaPirbvBqvtv6ds
	 oCEbhY536jYOwWiB4n7lhYAKI+3v+I8P6OSBH4y+LnsqDaXpk0RWhNNuQqhxf8U6WHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=d2uY6Okt;
	arc=none smtp.remote-ip=91.198.224.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [91.198.224.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C362C606A31A;
	Sat, 12 Dec 2026 06:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C362C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=d2uY6Okt
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.100.2)
	(envelope-from <prvs=6820b448db=ms@dev.tdt.de>)
	id 1xcGSm-00000009NPB-3x9N;
	Sat, 12 Dec 2026 07:20:09 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:SECP256R1)
	(Exim 4.100.2)
	(envelope-from <ms@dev.tdt.de>)
	id 1xcGSl-00000007OvQ-3LcP;
	Sat, 12 Dec 2026 07:20:07 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1797056406;
	bh=DfMC+cS6nWkvo96bKJuc5+y8d3WdjOtNeyLa5fL2MDY=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=d2uY6Oktqoz32Rb9gEnlPoQ6uxWXx/a1cldloGRi9Un3FQiLfRBk+33bxOwpgw34F
	 wiPUQ+Dz7XNVycYhvtO14f1IHs6aadt0nirdyuiacGOsFs3WefqZmK8efRsAxZSW0R
	 TacbDcJZCscMLpg82aZZHSP7OQKROriCE1GA7xbUpZVFMVD6upqH6HMRAZPCA3SfFC
	 P2sHeTRmhjZXrIKUnH8tvpaKkv68Bj/FqRB4/J3oPLbWcczavsZgThZV2mRMmiC1Nn
	 vloPfpq0nXhLXcvfFZ0v8peu5TH9ZXTls3A/19lWKtFyk1aGkD9F5U3zkI9Kg2/a9H
	 k76pOMVOvxVVw==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id 7D332240041;
	Sat, 12 Dec 2026 07:20:06 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id 6B286240040;
	Sat, 12 Dec 2026 07:20:06 +0100 (CET)
Received: from mail.dev.tdt.de (localhost [IPv6:::1])
	by mail.dev.tdt.de (Postfix) with ESMTP id 720D82B3F6;
	Sat, 12 Dec 2026 07:20:05 +0100 (CET)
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
Date: Sat, 12 Dec 2026 07:20:05 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: "David S.Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, linux-x25@vger.kernel.org,
	netdev@vger.kernel.org
Subject: Re: [PATCH net] net: x25: serialize route updates with device
 teardown
Organization: TDT AG
In-Reply-To: <179664974081.59020.2605713911817216042@jaeyeong.cc>
References: <179664974081.59020.2605713911817216042@jaeyeong.cc>
Message-ID: <2b7da9d0c3c732a8ba5bc0c7a275b1ff@dev.tdt.de>
X-Sender: ms@dev.tdt.de
User-Agent: Roundcube Webmail/1.3.17
X-purgate-type: clean
X-purgate-ID: 151534::1797056408-0AE09EF4-C7C58B79/0/0
X-purgate: clean

On Mon, 7 Dec 2026 14:22:27 +0100, Jaeyeong Lee wrote:
> Hold RTNL across device lookup and route update so NETDEV_DOWN cannot
> pass the check before insertion.  Also remove routes on
> NETDEV_PRE_TYPE_CHANGE and NETDEV_UNREGISTER as a final teardown
> safeguard.

Thanks. Removing the routes on NETDEV_PRE_TYPE_CHANGE is more than a
safeguard: unregister_hdlc_device() detaches the protocol, which sends
NETDEV_PRE_TYPE_CHANGE and makes the device ARPHRD_RAWHDLC, before
unregister_netdevice() takes it down. If an HDLC driver removes an
interface that is still up, x25_device_event() ignores the NETDEV_DOWN
and NETDEV_UNREGISTER that follow, as the device is no longer
ARPHRD_X25. Without this patch, the routes would then outlive the
device.

The netdev AI review of this patch [1] points out that the entries for
forwarded calls have the same problem. x25_forward_call() stores the
incoming and the outgoing device without a reference, and
x25_clear_forward_by_dev() only runs from x25_kill_by_neigh(), which on
NETDEV_DOWN runs before the routes are removed. A call request that is
forwarded after this cleanup, but before the routes are gone, adds an
entry that outlives the device. Every entry of an HDLC interface that
is removed while up outlives it as well, as x25_kill_by_neigh() never
runs for it. That is pre-existing and doesn't need to hold up this
patch. Would you like to send a separate fix for it? Otherwise I'll
take care of it.

I tested the patch on top of my pending x25_kill_by_neigh() series
[2]. My X.25 tests, which set up calls between two lapbether devices
on a veth pair, pass with lockdep and without warnings. They add their
routes with SIOCADDRT and include "ip link set lapb0 down".

[1] https://netdev-ai.bots.linux.dev/sashiko/#/patchset/179664974081.59020.2605713911817216042%40jaeyeong.cc
[2] https://lore.kernel.org/all/20261207-x25-kill-by-neigh-v4-0-88eea241a0cb@dev.tdt.de/

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Acked-by: Martin Schiller <ms@dev.tdt.de>
