Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135111;
	b=CrchgMlIDgASgRcfr52PyraEXeet+gG2RIOArDLIFefS7YwYfP5GScXjKXREy8ZhLqE3
	 wOYZnQv7MLbmfEU5y6BIoI7AB71ONRp1ZR5JKBtFmG8sBzI6LvBW14PZhPMQA98F2ERUb
	 kwU0+yx7GkBu9XV0pnjanQ6svuSjZiCTRs3WYqsxwEBKZyccThAFcXzQkpHgtXJ4OcN+n
	 9YIcJ6sfTH9b+XaU/qek8bnFb+dtZElTST1HkZxKsusAxuaoxVeLov8o/SfO9ZxJPj3+x
	 JTB81dtNVo1M2DMH0xCRT3Vp6W9uMuxtLarrdI5QZ8Bpj+HatR6PPkwM6oYsA+bMYkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135111;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=Fqdoflui0YSpcvB3FtmK6kUT3X23FnMbstR6Se1lDXTYZEXx7AwzkaGy65UxjHxiexYm
	 Xi9EjRjq2knx9bda+pJiJxuQAu69zATvU9vjpOYMzj8QLW+hq184l7ljwBPsSyQUHVWOW
	 j+D2bTkUYEkHEHL06+5pyy2ki49HWXWjzGgEVr6bpg6Oe94qQlHzkFApuW7aJErmizvHG
	 oMyLeAsCLboiHUG8BNKTc/i4OTtwxvY/Qxxf42/pyyl3YCDI2AGeXeXHPbMP1KS+eF5tC
	 ELz1oKw5ZQ7Mv4Ej7702uK6GBxgmN69kA/EFaHlkDSuQrC5mzZm0AMve5ANhQAQwzXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+c5XfDV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCDF606A31A;
	Tue,  1 Dec 2026 14:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E+c5XfDV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 489641F000C1;
	Tue,  1 Dec 2026 14:25:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796135110;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E+c5XfDVc4gN3uspw5m+uXzM2WDelr9vgsUFT2Fls9OdmxZ+7ddhdKSdbqMhyY3kS
	 3Vvtd5piNpZRBhsyUa/kidQTR4g6r+KWB4fsq4oE2E5TGxrDySH/7slfPKlQwtyAqb
	 T9jOZD9/wdm5sJURoGuHI5UTzlo+wTquoOel48FP9hWkuidpwVC92XfMVivkDncM+y
	 S5050L7gC2bHGuBxWqPK3Vc7JNmzFLSPxbETe9iyDQhkbSFmVL3qlhrPIOFvLbrahE
	 MA4pKT3qbuQJv5Jh1Ke2iXfiIV/pSPuSFzQ2B//kzE7BvFDt7OEx3JF3GMWih4rhrR
	 m93BqMHB/xEAQ==
From: netdev-bot+sinfo@kernel.org
To: Shawn Shao <shawnq1@163.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
 Xin Long <lucien.xin@gmail.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, linux-sctp@vger.kernel.org,
 netdev@vger.kernel.org
Subject: Re: [PATCH net] sctp: validate SACK gap-ack block ranges
Date: Tue, 01 Dec 2026 14:25:09 +0000
Message-ID: <179613510982.3305.15224011946233314108@kernel.org>
In-Reply-To:
 <179613469562.187341.14965162957276514602.1796134695.3-1-shawnq1@163.com>
References:
 <179613469562.187341.14965162957276514602.1796134695.3-1-shawnq1@163.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
