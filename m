Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796608221;
	b=DREAkKu+n9ptR6Ag9ZWDW6UQ3LkMr5tSA8C6HJFqi0OgFGQDKAuJRVPNyr2klogZGLWC
	 KWt96nUp4Of/omqZ+2uNjvUd/mzjcFUVOjmzDWOxzUk86Wgh2y0z0Sgvs3km939WeA+Ub
	 VaxYIO8RFz9+0DF4zknCc7C88O0e8x2NmZZupZG3bgFsySfRNJ9jM5GkRlCjo48OxWqam
	 c3l3aXayBx3LahyCbXKx7du7EBLMFEbSTUb0QBp0fLwQGJNb3wIpR9tU1udR9JC2xjNYj
	 g5NgyZed/0AjYoVEOma/p8vKGFNIgI0PHVjo53RIz+aN0kTKNQt60pOtllBaXLt+rGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796608221;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PEMfA0UAhZS+0VFZrDZDaBw+1EtJc8oSr1txvpWTPc4=;
	b=eZ5qsHbItIdprLWOA6riK/0cXdPR9ScnN1srmMZ07MYhrO67BlhblUMokZYUVFEaY19l
	 s/VKPU601dpHVkIXmnD9LCXfRtTJtZL+Ft/CbbwOZ5nO+1LT2wcXBHnJYqpWwwgEc+4E+
	 8QgkaffzJrLuo2PU4FP/5knzKrTkFRHGHdlfdCguWxippMfjQqHbGacjiOmBUTqBxqFLF
	 gjbHJFU+uMUssE69907bJbYFikgW6/ceqhlz2RQ98r3Kwz8DeTSPXtXghsLkUo+6ONI9t
	 THtzBobw6GxzY8B7XXQIzHGxoGFzZLbPYqcJhPol7j2dROPaYEA4Frby8J4bF1RtD3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=VfG2BBEG;
	arc=none smtp.remote-ip=43.163.128.50
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.50])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A17C606A31F;
	Mon,  7 Dec 2026 01:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A17C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=VfG2BBEG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796608212; bh=PEMfA0UAhZS+0VFZrDZDaBw+1EtJc8oSr1txvpWTPc4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VfG2BBEGtyQZouH71Q39YZHw4+Pqan5fFHK5bJDSBKYKiswxLN4gAv5a4d66MQy7r
	 FqhyYeL5TAKXe6spcMRobPzzCbjeSOBW3ZC44TviuKHFcnzD2RhnSLE5W/S0G5XJkz
	 vtn2KyI0ZSwX5Q7SdRzmWWX7tGQaOyDar4RwiSeY=
Received: from localhost.localdomain ([124.112.248.24])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id C879F6A6; Mon, 07 Dec 2026 09:50:07 +0800
X-QQ-mid: xmsmtpt1796608209twp2ue5ox
Message-ID: <tencent_417B90EE4E3931991637A2BB4D5AE045A406@qq.com>
X-QQ-XMAILINFO: MjWYeZx6uaLNKCcrCq4PHd/GzSrHu/B6PL78jqh5ekGnz+NjFtgZSXUkqRUER9
	 YqsrFwCNSfHQGXcnWkySVzy/RR7WdOcwg7U/ExPcolf7x/ruI6J1OD8hHuyODIO1pCGRxlqWRIdt
	 tmSmiz0vo9/Dj8+1pyuRWkT7Yn8bz7UW1KvyoD0nppR76zr+JhmHKWxDJc430CypwljlnY3XzmUP
	 PBuXnWD3i5XjykigXtukw/cZKB1x8QBant7Zq5L/6WNcjx9AiPc/7k/ODeYjSSdA8H808jraCnKr
	 KqC6gNfyBQ/OvWIY/VC+be1luCciVSLOi9qQAmqpTmnDfPIYcSsskSnKilr4sIHM7i9cj5g1knzU
	 ZNOZtSeU1s0haH9egEhYLfvTOeIy8EyIA/oGEAcxRZzd6/Ff9JnRe1XGvMkaM3VfZGv47Rd/J4P5
	 Pj4Lq73vuuMxHl6ZdjTvyfKf5E/aRJOKel5MhqAD4FM0CZlSvgJmcSTBF3Vb1pZ9QSC8ExFFXpGZ
	 kRIcyqNzObEv4AZpg/mEMWq4STC5yUId67U7Wv4jGtEs01eDTHn9BSrrFKAwpSatguPrM+d0d/AI
	 qKb3gJl+2VftkJUhLvPkbzJ5GOD62yih0Sm9R5e3xsRSWR9WjYqfia723QJmxhdhCxN1esazwc0Y
	 8r/+AYZ+PYhozKOnqZNCo6nlLLkzHFzMKilHVsJN4oVXv8hE5gU8ok7sViysH9g+lSlMXwNT27Dq
	 LXbLB7B1k27afn8fNnJKa6l1V2pqJex7J3XnX0Ec28fe95EsAHQDs9Wfmmy9PBcuH5eyBjNTitgR
	 fQZqEzdmNlyQ4VQodXAAJFZuLupI1xhJkl4WI9MpgPHRy4k/vv041HT1BXE/9morzz4D6f2nYRxm
	 l9OfRYqgLVzRUe2o0bWLfYjM+4LqQfhCmCMF80iyWkTaz04WtZfS/5zJP59iRGpCAtFy7gTyKzbB
	 7K72ILUFKwlW9Ic03BDON/Wj+CWUYryGQevsxE1CTuFOhWfKIgCfQ2/zPj2iMBVxqyP9hUnaVXv3
	 1L9k0KgmjaiKCD6lcmmIHS9N5+eQCHy+A9UAHQL58hYescv+kg
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
Sender: superskidder@qq.com
From: Yu Gao <SuperSkidder@qq.com>
To: netdev@vger.kernel.org
Cc: Martin Schiller <ms@dev.tdt.de>,
	hdanton@sina.com,
	davem@davemloft.net,
	horms@kernel.org,
	xie.he.0141@gmail.com,
	andrew+netdev@lunn.ch,
	edumazet@kernel.org,
	corbet@lwn.net,
	willemb@google.com,
	linux-doc@vger.kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-x25@vger.kernel.org
Subject: Re: [PATCH net v3 3/3] net: lapb: transmit frames outside the protocol lock
Date: Mon,  7 Dec 2026 09:50:07 +0800
X-OQ-MSGID: <20261207015007.22333-2-SuperSkidder@qq.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179649235593.3146.905729325799246245@kernel.org>
References: <20261202-lapb-unlock-v3-v3-3-65b6ce65141b@qq.com> <179649235593.3146.905729325799246245@kernel.org>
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

v4 sends from a BH work item in LAPB. tx_running, the drain in
lapbeth's NAPI poll, schedule_tx() and lapb_transmit_pending() are
gone, which covers the Medium point and the three Low ones.

The BUG_ON in the SCA drivers behind hdlc_x25 is not new. v4 leaves
hdlc_x25's transmit path as it is today, so it adds no call sites
there.

