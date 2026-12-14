Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251405;
	b=SIxNryj9ZPQI95KAgALVbexKh8JKClKEvsrBOZz/u83XlYqdTjQxrt8X92E2myBllV5P
	 99nrCuK4j9Ww/sZ91x+VAXsdMlNM/iBwajaCOww2OFkmHCO5XdFEYMJ353EU5srmae9h1
	 jrtEnob50esdhVJC7HT8KzZeglat4KfXd6AZBtjCOLNWQ2gVBCsMyDhawfHBedvtmBgfy
	 p04PtN1b9hUY8jOQWqdsOfupVnQr5wk4JFQ9tncNwPYDlqFF6I5mCVv2LSyV62nhmCPr7
	 qoKJPrx+KO/31V9qgrQr41dVR2DFhq8JcT8kC0Plu9ge7aK1HQYQMENUkCPRFUj+SDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251405;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=hETitVrcsr/EZdauex6HxQQyCC5NndKaOwNhls94PPk=;
	b=kxRP4yBMFPYRizz+mSbH0ohrVe7dcB5LkrrEQTeSvNtRYl8SgRZg1tR5L6MUKM7ELJv4
	 Ewir1fSPiw7Q13O1okZbLRe51FbJFyBZXhkVw7Cff0vthi25kKDNjQPX+3FQ3KOC9oV9g
	 SsySXeFE3A+spQPzVjuaKwcCSGgtyjCrMcilqWXm9HCkyKlmuiKzufwDz5Mgk1gfrnrxZ
	 PF6J18wDbIPvppIKkoOs+8OCx6Y7+oQjsipOud09OCrK43bzQ+8/NrWniZ+lHJg2P7Yix
	 rm93BhBNBLX6N5VmHCipEFEUf35ZtLe4uBHfYa5geKjNiibvPW5ErmC9bCDD6hvxSyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qq8tNFui;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B45606A31D;
	Mon, 14 Dec 2026 12:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qq8tNFui
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F46C1F01563;
	Mon, 14 Dec 2026 12:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797251405;
	bh=hETitVrcsr/EZdauex6HxQQyCC5NndKaOwNhls94PPk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Qq8tNFui7h7G5MKU49ErpAzvVsKHED255GbB4y4biho287YvR10xHtRWYyzsgprem
	 8TczQzbua4mQAxV8OlgSEQ5wpfEb5Ier3OqyJIsQRlSdUhCZqN57fGmD8qL0LPaSns
	 hz8I/Y8sCzFfqXpcbtjr601FWvzB+JKEVbYnckvN1/BaX5eTS0T7fuwC0XCQ/d8lsM
	 lAyqGjQylbkXXFziSBz8BmA9RT0FZ9XBugffKThELMLZgzpAIQ3zKGRWQCb0ioZ4DA
	 T3jKOYHOabL/42xbkfb+u7RGxta1C8h3qCgG/J/t8VmmnGWKJ/R+8vt43UrpiStRPj
	 ZKl1Mzv0wsc8A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C5A3808236;
	Mon, 14 Dec 2026 12:30:05 +0000 (UTC)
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
Subject: Re: [PATCH net] net: x25: serialize route updates with device
 teardown
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179725140440.2887017.18109188417585436179.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 12:30:04 +0000
References: <179664974081.59020.2605713911817216042@jaeyeong.cc>
In-Reply-To: <179664974081.59020.2605713911817216042@jaeyeong.cc>
To: Jaeyeong Lee <lee@jaeyeong.cc>
Cc: ms@dev.tdt.de, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 linux-x25@vger.kernel.org, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon, 07 Dec 2026 13:22:27 +0000 you wrote:
> X.25 routes keep a net_device pointer without holding a device
> reference.  They are removed on NETDEV_DOWN, but x25_route_ioctl() checks
> IFF_UP and inserts the route without RTNL.  Device teardown can therefore
> remove existing routes between the check and insertion, leaving the newly
> inserted route to outlive the device.  Reading /proc/net/x25/route then
> dereferences the freed net_device.
> 
> [...]

Here is the summary with links:
  - [net] net: x25: serialize route updates with device teardown
    https://git.kernel.org/netdev/net/c/45bacdddb52a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


