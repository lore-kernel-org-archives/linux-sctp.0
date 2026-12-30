Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651667;
	b=IDV+tb7D12rPDclQj9PPm8XOopGiLurHzskcgNDNKWslg9mzfMi7kY+34IqYQvrObdEe
	 FdrloI7i8bpfPawQzc+1DcNjEhPrRys2fdF/xfcuKWQ+C+10/y8wsvElSoLLzgn7KaDE1
	 FPYsH8reBFeEX4HnLkNiM5EZXxMibnbkkcVeRGXlwmaOmWSIWaTK5aNLL2ffs2mKuI+/m
	 CdgYVmdgeKp2aGYgPLDGEcHnv0f8401MRNqcLm3HWI/+TktXJOgqPOAGPtmprCihuntHP
	 pQBlQarV98EShoKnb0/Ro06CXD5H51fNKebqXE7+j3yZIDaNmLVx4UzegemEe3p2v9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tp4yRq/J8uBj+xlMNl47mMeERAiprClvNyY5lCB7fTA=;
	b=FjRWBsd/pHWqbAXsAmSYvQMg/EmcLOnj6TQ+0cI4FQpNkRkWXR2SEl7V/ZXWUHGwc693
	 L5wvrjydaM6PnLBRn0cvvAXKiWWKf9gWPjiOk869RGmWyjU9WFH9v1mNV1Hn+q46QAUiw
	 0nBz4j+/o9dQuayOrVnoT6xHWH1295/ovM2SdlYjz+O3fkWOGIBK5Az+MoefprVuCgx7k
	 xZrRWWRkKLuB8OzIJChyEfY0qwB56ucfPvQkq8bazwk4S8WeFybgCVxj2qsuDKFNV6qHe
	 HZ0EmtkdsEM/gFiL7/XVYnencCJJf3ebMiFt93Zf35AsDGhmody16qz7TPgJVnVX1tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8Hvx3NA;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1CB7606A684
	for <linux-sctp@vger.kernel.org>; Wed, 30 Dec 2026 17:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1CB7606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8Hvx3NA
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8dfd7870927so4426286b3a.1
        for <linux-sctp@vger.kernel.org>; Wed, 30 Dec 2026 09:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651666; x=1799256466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tp4yRq/J8uBj+xlMNl47mMeERAiprClvNyY5lCB7fTA=;
        b=Y8Hvx3NAgb++be91UDdahV/dovzlRcZoR2w+5MTE//AXU4q5EScDv6sh+3IKaDsq9M
         uiWJO+cEHw9NlGAZXDrLOndGLwwf3RMlH6yktpHXD0SLJ2kV9Ez+BxVYEHoDWfqJXGOa
         JuqJjzFkcUm5GmNNK23w3uYCm3M8q33m8jMgkYLf6sSy0dYecm8MaWRTZIrp62KGPXjq
         tThObFtRZyQfT+e+9t9GV8Kh0jvy2YHXZGVHoyejRfc3B/F3mFN1uC7CctfURYYD2TFZ
         ozMBjQ6wmIYYfrhjmgrjM2Wo7brKysp0qI//uxVAt324zTcO8kcPFE/8OGiPqIv9wM3j
         5ULg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651666; x=1799256466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tp4yRq/J8uBj+xlMNl47mMeERAiprClvNyY5lCB7fTA=;
        b=PlDrny/slRl/p7XWOJSGafLRV29mVf8cEhQE721lOzvbr02GN24TEI/x5kugPN+8sR
         PwD9UImr+KG0q6Ec+M0nhlF8ECpZtwhlqUWt244mtVIAhhM06xGVzdRbj4DW/noaGtj0
         cuSfB2mfOeYIsNv5rgRi0CIBhkhad2YtMHdeAhUXSVmqqi0s+ciTd675isq024hzJb/f
         0yNcaf/iYosxaWcNfgv1+8Fu/1h1Jz6Cs2Yq8XhIX+J3hp13efs+IyhqsCDieOU6IiKn
         95SqnZrOQYD66Eqezp+e0vdN2iyyjqpoG8TDn0HMzBQjyiTbyWHupNC6zyv5xhdbosms
         DwUA==
X-Forwarded-Encrypted: i=1; AL+hErGEPwzKxOBAK2sz8amZdJ1ItT8qIRVVWunD0zSonqyjNvQ0tRO4dNs1ZNOyOgHcGNcEnG31uNiC+c3T@vger.kernel.org
X-Gm-Message-State: AB4q+uHihXsmVAZea7XeIT1CecbGw8O4L3K68L/GDUpi88XW0PwB9LR+
	PSm8/69qz+RnRJE54coiLEXakOZvK5TU1sE2jWBTuiTLLYWhWueNo1iU
X-Gm-Gg: AZFdTZex/UbSJkCjtuBMgNxPXxlh9ZyXVWiIeM54JTxu7/ZP+GJcy/VNMgaP2gY/G98
	ChuFHgQ2+UWDb0UaehEtpGnCBF4Wmt7HQG1gl05CzxcJlxKYUmYr+4mBfAVfuwBrrmF+5Nixa56
	oyhzibzXrwL8IOlwxmS51HRo25b798oAHOZAkjrfmdeN/0ssm+0EyqZ0wDcw44+VZNjibIxmI9W
	/vOC8IOoiHdfl9FA71kgAULcV2M1w/yCzvHnhzA4or3efhi4pwoj7yFwyKHQ01IdjhmXq8Ldz5v
	ZlDu1BeKJCdNrzIUZbDWYpQX7VdJlRvh7C1KVNyzWFG3SbgLrL3aVXvvjCteAI/Yns+ezt4wuBa
	O6Y0UAEchfu38Ek5Yccr3uO1T/KlY8ZGXqMZIRCjqR6wXNdTHFF2k/06itwEqmDoHQjxvl+OnRL
	BjhJRrkl3R9p14LrjzJXpqUmFklaGx+ogwdRRygx1BjyDnSOTiR3emks9vurocfTftBdZEACCL3
	OJNEVz9g6+/T43Okn3n8ZIH44dD0L+80U0COR+nsPU0dOC0cpugq8T1/YO9iIiE9B5jwh4ava2J
	Wzq0zx7kOCLemVQkCAK06pxsQX3jnA+gtnTq/JFWuQNec382TfYP90k5ZnMYfR9LlcoA64FVfQ=
	=
X-Received: by 2002:a05:6a00:2e15:b0:887:1bcc:3c25 with SMTP id d2e1a72fcca58-8f274e26772mr21632774b3a.51.1798651665892;
        Wed, 30 Dec 2026 09:27:45 -0800 (PST)
Received: from cc-lxf.w453y.xyz ([59.164.88.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462a0f5csm23784993b3a.57.2026.12.30.09.27.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:27:45 -0800 (PST)
From: Abdul Wasey <w453y.me@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	Xin Long <lucien.xin@gmail.com>,
	netdev@vger.kernel.org,
	linux-sctp@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	"Mohit P. Tahiliani" <tahiliani@nitk.edu.in>
Subject: Re: [PATCH net 1/2] sctp: start shutdown on restart in SHUTDOWN-RECEIVED if closed
Date: Wed, 30 Dec 2026 17:27:38 +0000
Message-ID: <20261230172738.26542-1-w453y.me@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179864434605.2435140.6438205901320207074@kernel.org>
References: <20261227172253.4105668-1-w453y.me@gmail.com> <20261227172253.4105668-2-w453y.me@gmail.com> <179864434605.2435140.6438205901320207074@kernel.org>
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 30 Dec 2026 15:25:46 +0000, netdev-bot+sashiko@kernel.org wrote:
> [Severity: Medium]
> Can SEND_SHUTDOWN be set here on a socket that is still open and usable?

Right, it can on a one-to-many socket which is not listening: shutdown()
returns ENOTCONN, but sets the flag. v2 only checks it on TCP-style
sockets, and has a test for this case, which fails with v1.

> [Severity: Medium]
> What happens in SHUTDOWN_RECEIVED if the GFP_ATOMIC allocation in
> sctp_make_shutdown() fails here?

The association stays in SHUTDOWN_RECEIVED, where it went back to
ESTABLISHED before. It's not worse, so I left it as it is.

> This is a pre-existing issue

I'll look at these two separately, after this one.

The comments on the selftest are fixed in v2.

pw-bot: cr
