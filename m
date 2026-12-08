Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796691754;
	b=wtqpEHJ+HBXj7it/WxCxnzu+R6/8kOMM6A2ufVLUGy1lZnO32nBRcmsDWvmMRWCd7WQ5
	 1g5JscHn+/tdLLZu+c62e/WjVfIQAIwHyd9C6BGuFOJHjIEcpx32TbMMZvp1UPjfnzGwv
	 LKQR9fGKc14LTm4DzKs8kKuPdz4dmdJm1wBbZAwiQ5Z71k10Jv+YCeEx/z4zYUB+9Sc1R
	 Kua3PpdjUAHufsgVoKf2kGJ5C2WpohemzhhhK7T/EyaCnH/eonfCp2FgwIbIG6ElfjDbX
	 ZtUgjXdENzEkEGRv87o5x+oTTyskq/D1UKpGW8gqF8r+LJkTP/yfVnll+R7dhqHg6gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691754;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=0aWziqAYDXRPMK+mO6VIM3a2qymBxvBjRMjpHS0Jfnk=;
	b=4FGbINIy7/R7DJ4t0I10y53zvjzXVzcaq0apvK8ZmMJehSs8p2qVFuF6Kxn/n+uw6FcO
	 TfTyt3UUEeBaaQsHkTN1kQ1LE1klVp2KEiRh4nXVlZLYhUOKnghDxajod94kLikMdVC6v
	 OkC7uH0JMzeUy040yMo4tbIm6GQfdeG2I19ycZjxDjlR4bjQDOseLdDhA8Lx2NOf0vE3b
	 dSropayWyDAngyYjy4B93WmLl3j5uJbliwn5j0tHsGDaPwMwFjW0qaxlRU7rRn4dFFAxM
	 QbTPVlGFqx/ogZJY3nwae3kYAS1viis9a6mUDo4dO8h1GToLxDbKCvKrnW8dp9xNjrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jaeyeong.cc;
	spf=pass smtp.mailfrom=jaeyeong.cc;
	dkim=pass header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=nxk4bheW;
	arc=none smtp.remote-ip=109.224.244.20
Received: from mail-24420.protonmail.ch (mail-24420.protonmail.ch [109.224.244.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1976606A32D
	for <linux-x25@vger.kernel.org>; Tue,  8 Dec 2026 01:02:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1976606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jaeyeong.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jaeyeong.cc header.i=@jaeyeong.cc header.a=rsa-sha256 header.s=protonmail2 header.b=nxk4bheW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jaeyeong.cc;
	s=protonmail2; t=1796691751; x=1796950951;
	bh=0aWziqAYDXRPMK+mO6VIM3a2qymBxvBjRMjpHS0Jfnk=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=nxk4bheWVoTOYdkpIqf7hJV0hOWNIfoF0Vfs3JsbBIVq9UTSqo+5J4SuyLsTtBTTw
	 K7ix9J2vuAv9y/yq/2FkA7pqAlqX+KoOtjzXs05G369PNpFZvx2KjXR5xm63+tTyj0
	 FAVl350UhfyPkDVDWyIU4qLZS2S+WiS/S2VOFMCjRpGFbNLk65tZlYugORX0P53DPn
	 mu6S7hPvxZ64SzVZnNNkHHljcpTurX4iZyHbxgoOWLAloIIgbCc2z3lHnpnhKuQjkj
	 T5f58I3M7V3FwFR3TPKwucv97qAFxhCLow+1I7yagEKZzFZwupJPPmL3eKGhvJLj4r
	 53M5fTC9D69Tg==
Date: Tue, 08 Dec 2026 01:02:24 +0000
To: netdev-bot+sinfo@kernel.org
From: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Martin Schiller <ms@dev.tdt.de>, "David S.Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, linux-x25@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] net: x25: serialize route updates with device teardown
Message-ID: <179669173687.79752.3690619016330033069@jaeyeong.cc>
In-Reply-To: <179665011275.3307.2130044112483811880@kernel.org>
References: <179664974081.59020.2605713911817216042@jaeyeong.cc> <179665011275.3307.2130044112483811880@kernel.org>
Feedback-ID: 177356447:user:proton
X-Pm-Message-ID: 63a0387594e9a8d2f03c6f8c3f80425d55dc5c17
X-Mailing-List: linux-x25@vger.kernel.org
List-Id: <linux-x25.vger.kernel.org>
List-Post: <mailto:linux-x25@vger.kernel.org>
List-Help: <mailto:linux-x25+help@vger.kernel.org>
List-Subscribe: <mailto:linux-x25+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-x25+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-x25+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

This issue was found by a static analysis tool and reproduced on a KASAN-en=
abled kernel. Racing route insertion with lapbether device teardown left a =
route referencing a freed net_device. Reading /proc/net/x25/route then trig=
gered a slab-use-after-free in string(), called from x25_seq_route_show().

