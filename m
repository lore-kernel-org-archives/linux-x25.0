Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.37.255.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796132248;
	b=caGbDdN/qZvnFpTiyEOj+e+4ytCXUjoVy3YJQzOHU/HC5k2XCKicj3kU8+NiqnPdnfcA
	 9x/cm4Y+WFblx+c9LotmxgkRxcVN6gUtUcZXhP1jtaXjNVnCQiigE1PM+Im6mn8IWooTf
	 adhd5u6N3pf5sMHDIvragpoBY6rujAz0nEzlmGVxyv2yEvOaqSz2SrKupN1VzqymhwoDQ
	 6N5dM/M06sEJowCrc+77DU5wi2uCgUyGmr2JT8Si//4e5wfODGIwr1OFUYUnb7kJBwKMN
	 X/+WQVUcrm1lSMYywmCc70LGdE8GwHGnS2cVKft3iycJwQ8f4uI4fxJDMMCG8oB+4OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132248;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:MIME-Version:Content-Type:Content-Transfer-Encoding:Date:
	 From:To:Cc:Subject:Organization:In-Reply-To:References:Message-ID:
	 X-Sender:User-Agent:X-Spam-Status:X-Spam-Checker-Version:X-purgate-ID:
	 X-purgate-type:X-purgate;
	bh=GcLDwNlootnji23XNzQeIM7N+fiVNcYqz9Mzg1DCJuE=;
	b=u1QRdS8X+TQqycf3S+DDZFCY0qOGC/QTI/pBobg9/Lrqz9D1Ya+1/A3gycLHZ9m6TDaD
	 AhbLrl6XtrfCQkP33snKdYDjJniP27SWprc+IIkCi3VsYK8kAz2MqrPn5eMVwTgH8Jm5r
	 ObFHeaBC4c59U2WTBOpQigLSlZPUTl3zDIO/TKoHPTsYhGpxhKsrnQ5QCSOOy14tf31C/
	 8xouXUDgEhQq/vgUlnmwREfiL9YIF+2uy39n/5quQc4Bqkk7NrFLZfu4E5hdKqPRdj3pc
	 JPyYA9JpWMfyAgUZCykS5uvLYyMErrmQTi1/zzbuk/l6qO5RjfQtzEDIHw0iB1mD5lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=ffZfLp60;
	arc=none smtp.remote-ip=194.37.255.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [194.37.255.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B070606A32A;
	Tue,  1 Dec 2026 13:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B070606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=ffZfLp60
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.92)
	(envelope-from <prvs=6809d4f748=ms@dev.tdt.de>)
	id 1xYO2t-00H4pU-Dc; Tue, 01 Dec 2026 14:37:23 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.92)
	(envelope-from <ms@dev.tdt.de>)
	id 1xYO2s-004UZs-QG; Tue, 01 Dec 2026 14:37:22 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1796132242;
	bh=GcLDwNlootnji23XNzQeIM7N+fiVNcYqz9Mzg1DCJuE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=ffZfLp60M+IahsCDf5qhsSq4GnYTDwcO+/CZ8qCUBRhgi6fnvqVVm6w4M95ZuYHRV
	 Bh8EUSZ/wm9IyYlZK2F7Sz5bZybyX3pfNqVlP4oSg9hlNReSzEAQnUmnFyALHpigmm
	 CvDsYjLn0ERLY6a+PSx1shObwbL5pBlG8fIPSzqVqbtkft8ZtPu756A0y3YCiwIqMh
	 aOq3hGtB3RnK2MsbP6o7ydOqAzS5oxo1auEi2ujFRoG4pWBg95bCOS/q+hClGPemid
	 MntLaBzPrqBl7jusy1okr02Bbb92wMF8R726RxWAaVmvSFSJ0fpFF6YToH3DBdhBb8
	 qfmCqOnzIkLKg==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id 38C87240041;
	Tue,  1 Dec 2026 14:37:22 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id 1CC04240036;
	Tue,  1 Dec 2026 14:37:22 +0100 (CET)
Received: from mail.dev.tdt.de (localhost [IPv6:::1])
	by mail.dev.tdt.de (Postfix) with ESMTP id D45E62B3A5;
	Tue,  1 Dec 2026 14:37:21 +0100 (CET)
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
Date: Tue, 1 Dec 2026 14:37:21 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
To: Yu Gao <SuperSkidder@qq.com>
Cc: netdev@vger.kernel.org,
	syzbot+8328573e4d0514392471@syzkaller.appspotmail.com,
	Eric Dumazet <edumazet@kernel.org>, Simon Horman <horms@kernel.org>,
	linux-x25@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>, Hillf Danton <hdanton@sina.com>,
	Willem de Bruijn <willemb@google.com>,
	Xie He <xie.he.0141@gmail.com>,
	syzbot+059a2795ad4cff2a2695@syzkaller.appspotmail.com
Subject: Re: [PATCH net v2 1/2] net: lapb: drop lapb_list_lock before
 waiting for users
Organization: TDT AG
In-Reply-To: <tencent_BFB53B9AEE4AF90B99337798FB43DACAC506@qq.com>
References: <20261130-lapb-unlock-v2-0-6b2e44e3f69a@qq.com>
 <tencent_BFB53B9AEE4AF90B99337798FB43DACAC506@qq.com>
Message-ID: <388f4cd33f31426cd9ae9bfaf254f8de@dev.tdt.de>
X-Sender: ms@dev.tdt.de
User-Agent: Roundcube Webmail/1.3.17
X-purgate-ID: 151534::1796132243-90AFDB36-7C73DB0E/0/0
X-purgate-type: clean
X-purgate: clean

Looks good to me, thanks.

Acked-by: Martin Schiller <ms@dev.tdt.de>
