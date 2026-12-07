Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650114;
	b=l+mVd/jxQLKyMmd/vaiiEAP0DqlM01Wx0Pppkk7oswSqMvrl7bltHHIcy6j1LnxKHP5H
	 s4xbjA7rVtdSa/BdYvCRW9mMAVT0yVonCx9Rv2aOgMzmNu4rPmgQDZsfsijHEcWLX8TwS
	 87CGgAXcqNtMWy0SkFMdyx3N4HLc6YLSKdMNmdFV8wJ1vDkCbfLXUH/hSmkqshlYL95gh
	 TvRTuFoEf8UOVnG/hkIaQV19YzxuHVoX6+lXgZTi/KFxP+gSVx7JM7Nw75UcTXyYNJ2c6
	 TTmU9jzNf3l5lbwi3hayXKSUC6P2nCdnC67rg+0awcF3Si09vfdGsSqaYhGTZsjRg9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650114;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=BDp+xEO6+wLIjf1ieIaDrl4A5Z2S0JwolYtt0pCRaXG/dWdZmZMsFtotf5819U4y5jLu
	 uu2fkCpQdCRnC+ULbV8XISPz6Doz5D6XrfByXs4KJM5MPYWw/d9DHzdJQYZGLGFqvHtoM
	 aFGelXV4GbSHQ9DrYE68Xyv9s96nn9Tib2Cjq0VnPJDapA9SEmzzoeoWTOO2K7YQXpc2a
	 x2Afy1hZuDV0JH+P3sNaski5d141h0eb3RUfs+O/u2scsmqHd73RAK+OZ9ZJjlEwjm8dA
	 Hg9rBi+XkZtCNIVawtI16Q8ZEkyjsDiWeVv6M52gUkzHNSIbha9xpmtva38buP2FQQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fG6UR3vf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED79E606A31D;
	Mon,  7 Dec 2026 13:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fG6UR3vf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4328F1F0093B;
	Mon,  7 Dec 2026 13:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796650113;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fG6UR3vfuyn19wCANyb/jMq4uTPQVf7weCxDCteBiFbc62yEwP99UNbKKvdmFCRuB
	 HtSkKLW4bsIDOVr/GoVqqhq+0yRkcHOFCnweOqbExNPiDyJQo7Am3vUiCq0WFf2R9c
	 jE4MOD4nJOz8Gucb9mYhrZNfPNDioRoSyMLDKV1AwwZa34n4GjYt968fBXay++rjxo
	 SQdDxQinOksAnV6aEqGocW4NzPRKALBpvP/zlaZd8pBGxWAMQalANnp86TQ20c91Xe
	 EUa7zSLVG5Q/cH2nG8b9d3NGDbJGVmnGUyIWZLDpU8OscD5KIBB6hKzEVNmxdXHfgR
	 GnPgnK9hBjT2A==
From: netdev-bot+sinfo@kernel.org
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: Martin Schiller <ms@dev.tdt.de>, "David S.Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, linux-x25@vger.kernel.org,
 netdev@vger.kernel.org
Subject: 
 Re: [PATCH net] net: x25: serialize route updates with device teardown
Date: Mon, 07 Dec 2026 13:28:32 +0000
Message-ID: <179665011275.3307.2130044112483811880@kernel.org>
In-Reply-To: <179664974081.59020.2605713911817216042@jaeyeong.cc>
References: <179664974081.59020.2605713911817216042@jaeyeong.cc>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-x25@vger.kernel.org
List-Id: <linux-x25.vger.kernel.org>
List-Post: <mailto:linux-x25@vger.kernel.org>
List-Help: <mailto:linux-x25+help@vger.kernel.org>
List-Subscribe: <mailto:linux-x25+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-x25+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-x25+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
