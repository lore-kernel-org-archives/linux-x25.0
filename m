Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028809;
	b=0uLRrZBDOCQUmVAlvmJnlKGGTaeVr/fG052aOVQlaxfINC4A5C8KP01tBoTPysDb2nhx
	 N2H2FKLh4QZ7K5k3A2IKIvAIF5iwyRCjTl6P0iFEv9r+pIr3uwIYXeTBCJqNZ0NDwCiSM
	 lAqcTlSDO6TMxFSXVqq71LrMdLopzOGyysHeAP0PS18wcl2mDXTp+NiTjmLozmjAFEY13
	 YRc2MOIrJMLdonA4kjvabkygTg+26mMYEVi/qti4586eqKICHcX3QBF6SpsIfk+Cj5W9X
	 1/vhT5D+VV+QTNFNFUzo/LnYNNsF0bKvxOjfBvRyLHpkjRpuvnVKFGY+ay179tEbnmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028809;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7WEsyOfj1RkSGwVNFa+ffMtZlsYxkxRz+qLxUZSbmPg=;
	b=ngF6IhQwcMF1Bqbebz97hR1bqv0S+mNJ08oI1R/NQBoa/sUvKmG3DfKmq0gYx89xOAMT
	 w2DzO/x7sxA5bwRK5CSdErkQJ9OmPFmh2R6laEbQwfyu7hRLLLPmpYIREnEK5CfegyQgQ
	 gcufiTzMRkjfSiq1LSGBuZV/oi44S/tAPaLzba9EK+e1zZNRmbqK72QHVjy34L+hXI8pJ
	 QP5GnvVRfAYMr4X3KgziyVUZPELiZaYs/DKK7oc1oBxAMhcTKv9IZjR9EfovW+uo9QuRF
	 MPOGksy/DThNwKAUZ6kJtlnPd/sgbxLvSr1tDaJ+n7vmGep12g9lwkhk8xCWwRqidNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YguuHbiZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE63606A31A;
	Fri, 11 Dec 2026 22:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YguuHbiZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A57C61F01563;
	Fri, 11 Dec 2026 22:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797028808;
	bh=7WEsyOfj1RkSGwVNFa+ffMtZlsYxkxRz+qLxUZSbmPg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=YguuHbiZn1uh/SMm4GIChrhoxq0vFC1oWXkzv36CUirc5HbMcBgqm5vwyWXS1nKVO
	 uXS6NkEahQKP+m49dxHc3rldFLTklwuIaE+BNToDrh8hnzDuIQe+wcbik1mU/D3HKB
	 AqZ5kcSSGVW7fRqQkFzONYS27lvHvwpteYfHsc1FXQXAAcwf5iPkXyp4SVySGV1FRf
	 n868j5rnrJmS4cE9FnhYjPrwWNri4ZdQQCA8j8vAMSzMXtXGwSkhyN54aHCeNHnsMV
	 3+l0IU6vnsbHhrs1dL73jBFf5Kluj2XlkMI79Vjorq4Y2MvY+mXbIqocm++dRUDhje
	 GE8RMRjx0rm/Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C4C3808236;
	Fri, 11 Dec 2026 22:40:08 +0000 (UTC)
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
Subject: Re: [PATCH net v4 0/3] net: lapb: fix lock cycles between LAPB and
 lapbeth
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179702880740.989612.16372861546179314847.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 22:40:07 +0000
References: <20261206-lapb-unlock-v4-v4-0-f439202955d6@qq.com>
In-Reply-To: <20261206-lapb-unlock-v4-v4-0-f439202955d6@qq.com>
To: Yu Gao <SuperSkidder@qq.com>
Cc: netdev@vger.kernel.org, ms@dev.tdt.de, edumazet@kernel.org,
 hdanton@sina.com, horms@kernel.org, xie.he.0141@gmail.com,
 linux-doc@vger.kernel.org,
 syzbot+059a2795ad4cff2a2695@syzkaller.appspotmail.com, kuba@kernel.org,
 linux-x25@vger.kernel.org, davem@davemloft.net,
 syzbot+8328573e4d0514392471@syzkaller.appspotmail.com,
 skhan@linuxfoundation.org, corbet@lwn.net, andrew+netdev@lunn.ch,
 rdunlap@infradead.org, willemb@google.com, pabeni@redhat.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 06 Dec 2026 17:48:50 -0800 you wrote:
> syzbot reports two lock cycles between LAPB and lapbeth. LAPB calls
> the driver's transmit callback with lapb->lock held, and a lapbeth
> device on a tunnel that routes back into a lapbeth device re-enters
> LAPB from there.
> 
> Patch 1 stops lapb_unregister() from holding lapb_list_lock while it
> waits, patch 2 bounds lapbeth's receive queue, and patch 3 passes
> lapbeth's frames to the driver from a work item, without lapb->lock.
> 
> [...]

Here is the summary with links:
  - [net,v4,1/3] net: lapb: drop lapb_list_lock before waiting for users
    https://git.kernel.org/netdev/net-next/c/98b33adc2d4a
  - [net,v4,2/3] net: lapbether: bound the receive queue
    https://git.kernel.org/netdev/net-next/c/ef48b3a43cb6
  - [net,v4,3/3] net: lapb: don't transmit lapbeth frames under lapb->lock
    https://git.kernel.org/netdev/net-next/c/eb1715772e7b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


