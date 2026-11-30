Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.37.255.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796022117;
	b=UH+zl6j6YaUavVqyif5xW+9oF47YrtKh1K9/zNLB7GLY/5FaO0y0giT8bK1E3YPe25A1
	 a1LCZw4q1CE86+Fma6e3EqW52QV2AX5GVwvJvANgLiUubK6ASoEL6QusWS5JIcRjQ+BGB
	 mfgnePAQSwCAVk2iVF4rwyfjkUD8b1OAxCwumDYOE40StW0wKRFFH9nKHV+0k39QtvCiQ
	 yZYdm7e34Y0QBYnIYWKIXHEJ0DoqzWMa4Tt1Tz3EM1/RFHAQUO06y5hWztebRrYGTUnDD
	 xINoWZ1Y6a7leX7/JG9ZLdXlBRsaFVfsZDzvf7ox8F9sQP6B3epMNNOhbmsWxz4Sqsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796022117;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:MIME-Version:Content-Type:Date:From:To:Cc:Subject:
	 Organization:In-Reply-To:References:Message-ID:X-Sender:User-Agent:
	 X-Spam-Status:X-Spam-Checker-Version:Content-Transfer-Encoding:
	 X-purgate:X-purgate-type:X-purgate-ID;
	bh=yUWseaE4pHcfIrzTxZRRTwHj+4sq9IbTS6ra8FUAyrQ=;
	b=qzdOTa8H+iZNUNQOQ/iuP6LgKvtSRIzdf6aDXF/4oWb5U1XqVtYRDZlVxAGvN/ENBqdo
	 VqMmvxxmD0zoHAr4hwtVxBpa3W/Peqxw8hzZengGz+M2NFToAIx0UtcrFhPMEDTPXA1jj
	 hekvlj2AvXLzjOf6i/bhe6w+y8uIIvNkrFc8fr4icIFYKDiYTNhckzfGnXm/+HeuA2hwV
	 ouQJuBVCT3oy83Mww9PxIis96f8wybye7S/QQZtos/8vWDaMNCwaXMlljaNr5fegA1K0Y
	 f3NvRzyIEbbvF+a0vtFTCdHLCol+V7rYp83q4OZ5Uokbppq4WUzXCvNhsjPIjyuf21Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=temperror header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=rZn2iN9q;
	arc=none smtp.remote-ip=194.37.255.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [194.37.255.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF2C606A31C;
	Mon, 30 Nov 2026 07:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF2C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=temperror header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=rZn2iN9q
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.92)
	(envelope-from <prvs=68083b2ac5=ms@dev.tdt.de>)
	id 1xXvOX-009dxK-Ev; Mon, 30 Nov 2026 08:01:49 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_RSA_AES_256_GCM_SHA384:256)
	(Exim 4.92)
	(envelope-from <ms@dev.tdt.de>)
	id 1xXvOW-00DOoP-S1; Mon, 30 Nov 2026 08:01:48 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1796022108;
	bh=yUWseaE4pHcfIrzTxZRRTwHj+4sq9IbTS6ra8FUAyrQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=rZn2iN9qAwI14FIgQWm0RN5dzJz32LKLK2+gWTvqSw+dAt+7mbmgoymKcYDawxdC+
	 cO5kneim0yagJmHhwbqIvH0jmx6t+iWkxNIW0Dr8MboKTrsh8LvP9N3p+uS7LMoJmx
	 cREwmelOKGY6FehCYnm119nqMmtRdiFmIt8sUf45JZdU01BSrZNUHiFnZiGKbY7pfi
	 DsAHeTsWfMM/4fGe2mkSeFlIJqJP6EhdM0JPXeA3QKgZ8rkULtiJIO16BNbHQDbe8l
	 Cy+/k74SBRm/3CxuC/FySfGbHS/Yh6/wZjutppPUtkMXeqxLDJkq4xak7/vHtuJbfv
	 9/13aEE+5F8Bw==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id 4EF3D240040;
	Mon, 30 Nov 2026 08:01:48 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id 47A59240036;
	Mon, 30 Nov 2026 08:01:48 +0100 (CET)
Received: from mail.dev.tdt.de (localhost [IPv6:::1])
	by mail.dev.tdt.de (Postfix) with ESMTP id 1C32D2A686;
	Mon, 30 Nov 2026 08:01:48 +0100 (CET)
X-Mailing-List: linux-x25@vger.kernel.org
List-Id: <linux-x25.vger.kernel.org>
List-Post: <mailto:linux-x25@vger.kernel.org>
List-Help: <mailto:linux-x25+help@vger.kernel.org>
List-Subscribe: <mailto:linux-x25+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-x25+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-x25+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 08:01:48 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
To: willemb@google.com
Cc: Yu Gao <SuperSkidder@qq.com>, netdev@vger.kernel.org,
	linux-x25@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>, Xie He <xie.he.0141@gmail.com>,
	Hillf Danton <hdanton@sina.com>,
	syzbot+059a2795ad4cff2a2695@syzkaller.appspotmail.com,
	syzbot+8328573e4d0514392471@syzkaller.appspotmail.com
Subject: Re: [PATCH net 0/2] net: lapbether: fix lock cycles reported by
 syzbot
Organization: TDT AG
In-Reply-To: <willemb.1ecc71273e778@google.com>
References: <tencent_AD34C10B65771ADD86725F3221EE31778507@qq.com>
 <willemb.1ecc71273e778@google.com>
Message-ID: <b6f6ff77acd2ea23efc7dc9bae0a3f77@dev.tdt.de>
X-Sender: ms@dev.tdt.de
User-Agent: Roundcube Webmail/1.3.17
Content-Transfer-Encoding: quoted-printable
X-purgate: clean
X-purgate-type: clean
X-purgate-ID: 151534::1796022109-7B550B36-B6F956B6/0/0

On Mon, 30 Nov 2026 04:21:06 +0100, Willem de Bruijn wrote:
>      Decoupling this at the LAPB layer instead =E2=80=94 releasing lapb=
_list_lock
>      right after unlinking in lapb_unregister() and not calling
>      callbacks->data_transmit() under &lapb->lock (e.g. deferring
>      transmit outside &lapb->lock) =E2=80=94 fixes the root lock invers=
ion across
>      TX, RX, and timers without regressing TX loop detection.

Agreed. Patch 2 trades the TX loop detection for a hard deadlock, and
the lapbether changes leave the inversion in LAPB itself in place. The
usleep_range() under lapb_list_lock in lapb_unregister() needs fixing
anyway.

So please consider my Acked-by on this series withdrawn. Yu, would you
like to rework it at the LAPB level along these lines? I'm happy to
review it and to test it with X.25 on top.
