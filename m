Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094016;
	b=X1Zin/t20Wt/2vnnqgDcR+fZYm72ZeVC+mNjuhJl8LqE5BaugGRW1SUsyyUQaOTzC37d
	 VatuwJWu/3ccVC1OnlZCDLkDGf0QHhjqEysQn50qvk8v3ne/VR+OPwYKfeSgk0hSkIrvC
	 rLXWDko65FqAvdBfshOgLDeCfeCjOkkeST0kOeH6YqXPp5wecmaVbfBPiP3DRCakItIKB
	 Ej3hnX1OHT6J0t79I7DSGQeHlwuRrG8x9v/2yW/ZPSMDTeTClJLjwmVVFx8rRtHwyK4Oq
	 vduxCY9oYMC4prMucF5gASD5Zte9zmGw8JIaSRQwToyyaVzyMmBGQFONVthVdzsRPEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094016;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=CkAyU/Yg3vL7xCSTLAlVNQYUKYnpgz7K2URj0VKK0dw=;
	b=Fvh0K6LobSWu6rdWgrrg2fML4ANr3k6mkMVYYGzkzQHf62RK/bvRXsziijsW1LJGJYYF
	 PD0mbB6p7Hqh2rWG9c43WXCYez44Q4s/GbGu0PGWvIszuZIebuq/OnoMN3MbOhW84Vls/
	 VwDEKQZoWJnqSwM6vXNlgbNJZc3G16iN0N790IDGr3FZXMvQMiTuozcI5xu1qac8CYuG8
	 wwvQuYeA+uscpBPYgPbVT451yRDDIWnDDYvufwO0XveICEjbaVjduElBZ0/qVLwOmqlPB
	 dpNKjlGhWiySPAu/5MNikVu3g5Csfc/FBbVuzXOtiNWJHj+7p0TXF63MEFtO+b3TNHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MrCmQTgT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9EAF606A330;
	Tue,  1 Dec 2026 03:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MrCmQTgT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBFEB1F00897;
	Tue,  1 Dec 2026 03:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796094015;
	bh=CkAyU/Yg3vL7xCSTLAlVNQYUKYnpgz7K2URj0VKK0dw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MrCmQTgTePzgbmNFoNtqpsz2Vy2RrTtHPboQwrxjHfneaNwtyQz3Id3gTXQbMxj1L
	 mzMhhxf8hAOI0gVJrB6+8Mp8gNXmA3bJ/3N02GSJqqFSCiyS9wzzgiUue8SodKWod9
	 n1dR/CZXVVicILuqcJGN6Z0edzFaELkBr0Ruriu7sRcGvQJWnGHThHuJC4CIcjK4xm
	 ZMsT+jzrD5UC97yTxSmUh+wPBxp2of/5Eo6NIW7bY+sB+nExfDWjHcCEBRct+MQeP/
	 zOkcQqIUfsK7QczRjBtuCk1v8SzNKNKLnWNb+XpkoHwygTQakB8jg/bScwhzOFWtYd
	 BHgB1iV4V2MAw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE9A238068C0;
	Tue,  1 Dec 2026 03:00:15 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net v3] net: x25: shut down T20 timer before freeing
 neighbour
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179609401424.4152033.7199109812614510904.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 03:00:14 +0000
References: <20261125103153.53012-1-f3lix.dev@gmx.de>
In-Reply-To: <20261125103153.53012-1-f3lix.dev@gmx.de>
To: Felix Hoffmann <f3lix.dev@gmx.de>
Cc: linux-x25@vger.kernel.org, ms@dev.tdt.de, netdev@vger.kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, linux-kernel@vger.kernel.org, willemb@google.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 25 Nov 2026 11:31:53 +0100 you wrote:
> x25_link_terminated() cancels the T20 restart timer with
> timer_delete(). If the callback is already running on another CPU, the
> cancel does not wait. The callback can then rearm the timer before
> x25_link_device_down() removes the neighbour and drops its last
> reference. This frees the neighbour while its embedded timer is active,
> leading to a use-after-free on expiry.
> 
> [...]

Here is the summary with links:
  - [net,v3] net: x25: shut down T20 timer before freeing neighbour
    https://git.kernel.org/netdev/net-next/c/60c044ad1c45

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


