Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796616008;
	b=i6o9BAF8TukHgFGg8rBlwYWtdOL65DUNSRPQ9zR0z/4zgISALukKbZqSB8MSQQu3iSLS
	 bMm9UUQ8ybardLGCxf3p/WhvUXpbYBrXZgBJcGuY5Lcg4n7rzqWgHzPvPln1azFlaD4cS
	 eimYYryJByj14ZiIN1OyLzuXb5+V6dK6EoTuS5r3FqQd2TGkA3mTz6HZ0COg44RCab32+
	 jrohCPG2xDLBQ4zvMCT22baLZCjrGgxEoFzq7hAoOR27fjUxp+AOlIeL0rvJRD3GpDRNU
	 O6sCMr6ZRGTHBJ2U4k+ee8r87nmp/poZ1yWw3Anmh9qhpPr39iSWcXjcYaV/0sy7EQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796616008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=jJ2XQvYh7AmZwLxk7W1sECpEg0BV1lvg7G/Ki5k+dac=;
	b=jswOOqBcGZnM24pqthdmFxbivWiJjIUrh28bRrxMA0AwsGmLhGwFZ75yC29vNP27kkBw
	 46LgiOHIxvuoyS/0D1vlNq/0G9OuzUjx+5KtDXoC2zo9rVEcWc1wPZcVnOWik3Eus8mBz
	 m1AOV92V25M8aQkYLUiyGV5JzejcOhk/SMSFdNMFd7bCoAtGsgw1vgzCGXxu4yrGJ0iag
	 dsd5fUV5ejG3WpxsVWLdoNehM+LeP97mJELLHl769pX5CAZ3pE6VphOpmXrQugs5Z/DlP
	 REjA83fB9nm8S/7l1/x5MSMMDXRmHn0zYI77sRuJHFAj7oHPUvNuN6lK7qANM+aisrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CjitT9pu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5700B606A333;
	Mon,  7 Dec 2026 04:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CjitT9pu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E04B1F00936;
	Mon,  7 Dec 2026 04:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796616008;
	bh=jJ2XQvYh7AmZwLxk7W1sECpEg0BV1lvg7G/Ki5k+dac=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=CjitT9puO4GqmU7VAY6U8jY4/X0y0FLr9o+U0AVKFT5AbYT4DgHawFDEAq2DF6avI
	 2rT0zl0yPx7t0QaBTKjPJFyzUYewIedIORn2BluWyu8s2X3dw8irYLB6YuZ7M5N9Im
	 QVRRMcX3uN6KbIBSfgvq/OCkskhXDPcIyvSjFuj28WZdpLWoXxkTfYxrffxiDHiXkr
	 gtbleT5bP76X7vurTUWLjqbJByyZuIwpanVAPkpBl3Al3hr2OVhrYCuXQbVLuBMrv9
	 KunUyLEzWqyHhuep9VSFtabtmhHPXFawW+2fF5YJEEOlHXE5Z5cTNPX72mLOen8L/0
	 Av3J0+GbO4H2w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C91D3808236;
	Mon,  7 Dec 2026 04:00:08 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: lapb: fix uninitialized stack frame fields in
 lapb_decode()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179661600665.3378009.460142020848827044.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 04:00:06 +0000
References: <20261130-lapb-decode-v2-1-d441aa763c33@dev.tdt.de>
In-Reply-To: <20261130-lapb-decode-v2-1-d441aa763c33@dev.tdt.de>
To: Martin Schiller <ms@dev.tdt.de>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org, benquike@gmail.com,
 linux-x25@vger.kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 30 Nov 2026 10:00:43 +0100 (CET) you wrote:
> From: Hui Peng <benquike@gmail.com>
> 
> lapb_decode() fills a struct lapb_frame on the stack of
> lapb_data_input(), but sets frame->cr only if the address byte of the
> received frame is one of the two values expected for the configured
> mode. For any other address byte, frame->cr stays uninitialized, and
> it is used later: lapb_check_need_response() decides from it whether
> to answer the frame, and lapb_transmit_frmr() sets a bit of an FRMR
> frame from it. How such a frame is handled therefore depends on
> leftover stack contents.
> 
> [...]

Here is the summary with links:
  - [net,v2] net: lapb: fix uninitialized stack frame fields in lapb_decode()
    https://git.kernel.org/netdev/net-next/c/1c00543eebaf

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


