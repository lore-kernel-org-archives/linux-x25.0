Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.198.224.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126834;
	b=0Z3gyyhXZdub6+Z2cl0xmG+W2r9RXrG5dtK+UEPwTSTO8FTxLV0h5KHrs+091gagX4xR
	 YyHnFjK5oF7iQJY1weczNX3EBtSdyQDfKKT0P0msghCWj+cSCETZUUBpU6I40+huR/zNw
	 wqIVUVOYszzS+3j+Fie43oy+HxqW7UM9ieXHVaKgKfj/vXf6jG47wy574Wq635EIyqtbz
	 hWH2OcCT2nW5Tq11yJZ8vq2aWhkQqmTCEgiPyK22PizqQZK0uqE6BPR6PpQGJj5zJ3j2d
	 JV1jF0mq0CBfs/xj5G4chRrNMJRCm35e8I8IbbEV9Si52LzNbkxS+w+UbCNEGiFUjMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126834;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Date:
	 From:To:Cc:Subject:Organization:In-Reply-To:References:Message-ID:
	 X-Sender:User-Agent:X-Spam-Status:X-Spam-Checker-Version:X-purgate:
	 X-purgate-ID:X-purgate-type;
	bh=OfnzcNbou//GBbNRxNC6vIzJFauonIkkLbtPnzlIdkE=;
	b=VQW3qJYUO6nYYHXVdO3HjKwgNkb27qjcUtSL7gtHJpJEu5znyIBsMjOO4VOxa8GT8ZDq
	 1T8qPI8cwBOJRh4tWvSLccJpMCuDFkrAn/CqaygOSjHh2uaU5Z9OaJkju4pxGA3jjOGou
	 kenw4kgEWjYzC4qAEo0FrAcLwhwcu5rmsWjrcm75oYWaZlhuPJ5P+cri80mzBkUnKQWE6
	 QdoGAPKFs/zLeXwIOMApybw3hU+pjj2CrYKV58m/NK3OkT8fmTdH2UjiRPvkyae84YH38
	 VNq8dQArg/S4v+joKH2gJp0GgUkGZFSXhVY5AYf5IbfFfiKVK4YzS87tfbA3hmMy3aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=ggYBA1cq;
	arc=none smtp.remote-ip=91.198.224.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [91.198.224.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97F90606A31A;
	Tue,  1 Dec 2026 12:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97F90606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=ggYBA1cq
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.92)
	(envelope-from <prvs=6809d4f748=ms@dev.tdt.de>)
	id 1xYMdX-002HFS-Ff; Tue, 01 Dec 2026 13:07:07 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.92)
	(envelope-from <ms@dev.tdt.de>)
	id 1xYMdW-008Iio-Kd; Tue, 01 Dec 2026 13:07:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1796126825;
	bh=OfnzcNbou//GBbNRxNC6vIzJFauonIkkLbtPnzlIdkE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=ggYBA1cqIW4IwkjXWTUqPca1FHmdRXV3KfFnKJEpJpzYTMneuCcjb5xlLxe+qtCiA
	 UrcJU+j8pvceWIgsCKyjY6b9mUQfbNKAJF3WqHPnYKB42jTlKGaR3GrJN4YIy5npFk
	 7OnPDlcqrrrWeuZUSS3otstXy6yzxpdsvTyHeBr0I1iaeCWOseUc2Hps7/4WznIOLU
	 3AAEP4+AxQVQEHnatA/6Np2/0uDXFNi4+WixRPogAmnfv8rD3GBdggTm2TRxZoeLTe
	 6bs8wgfpTvCY/PGnMf8hdeezI7gcPW+f1QL24EcgoJxmMHznAmPDZ7vgygxLEgKBuX
	 t4GYag+ZQfK6A==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id CB6B2240040;
	Tue,  1 Dec 2026 13:07:05 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id C097A240036;
	Tue,  1 Dec 2026 13:07:05 +0100 (CET)
Received: from mail.dev.tdt.de (localhost [IPv6:::1])
	by mail.dev.tdt.de (Postfix) with ESMTP id 8946C2B315;
	Tue,  1 Dec 2026 13:07:05 +0100 (CET)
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
Date: Tue, 1 Dec 2026 13:07:05 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
To: netdev-bot+sinfo@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>, Hui Peng <benquike@gmail.com>,
	linux-x25@vger.kernel.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v3] net: wan: lapbether: validate the frame length
 in lapbeth_rcv()
Organization: TDT AG
In-Reply-To: <179612538976.3305.1172327481071345665@kernel.org>
References: <20261201-lapbether-length-v3-1-97ab596a6714@dev.tdt.de>
 <179612538976.3305.1172327481071345665@kernel.org>
Message-ID: <7b32a8fc710616b780af9f38127faa13@dev.tdt.de>
X-Sender: ms@dev.tdt.de
User-Agent: Roundcube Webmail/1.3.17
X-purgate: clean
X-purgate-ID: 151534::1796126827-83C12D96-21AA9D8A/0/0
X-purgate-type: clean

On Tue, 01 Dec 2026 12:43:09 +0100, netdev-bot wrote:
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

Hui Peng found the issue and posted v1 [1]. v1 does not say how he
found it; it carried an "Assisted-by: LLM" line, so an LLM was involved
at least in preparing the patch. I took the patch over and confirmed
the issue at runtime with the reproducer described in the commit
message, without kernel changes.

[1] https://lore.kernel.org/all/20260919223433.3882618-1-benquike@gmail.com/
