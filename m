Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036175;
	b=WsB3LVSxaGt6DLEHfHPbbb59KIwBtrP/Tcqd/Hd1iRkjlx1gyL5aLRhd4y5gx9AzmueS
	 6c46ndFLSLLI9MDtWc/9643M9eC7j4R/j3rsmjj3EFWZBq80Q8b613eTaJctwBxSCBA7H
	 8qPj7cWOn136D5PrXDzgCf5l3zI4wAwqA+plwg90+r4TUWrx+5ZG48FWkj9FBq8bO7Cbi
	 xa3/TkqaOrTJS6t7cWQHhMXRnjgIO2KLrZnNAWnTIg1o6Q4ql3oZQMKYHXWXuvNq+Xnm7
	 fIgdE6/LyXMRvuK3OmmZN+Vnq/eC6ibzOEamuS804V4D2emN+K2vtEph4jrZr97YWOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036175;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=gZKGjucbIbmcxc+b/0PlDl7fX26/l/PDu+BiKrBzcTul/PK70kR2NLqmqA+8GhiaVfgZ
	 3NpThMALmKdDXNkpFyeX6K9OKg8E1vpR2N4CXPXdWJq2IW4X4Sj2zXTFaKKTb7hnKP/QY
	 xt1jh2j7+axnpgQ/kK89uSicbQl38wqU8OTeTipj7KMvZulTAVrpDu4QJt50ShzxUXaTq
	 s8OR6KHjBKaUETfNZXYtHa006DICaMBNpKZSsUK7l7dRUMzt1fRN90PZBhKYDyKsC3aZ6
	 veUNMMAWLnbCI9lhi9+QEmIWJVwGE4UKp+hzYGeFNHWpaQchOO+y9G8P3FpNGjv3YpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPp7r631;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 924FB606A31A;
	Wed, 23 Dec 2026 14:29:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RPp7r631
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 852F31F000D9;
	Wed, 23 Dec 2026 14:29:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036175;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RPp7r631KI98GofWAcaIqRU/u9NkuoWIxyj8uXkNuXYeeJKKWaZjqK1Lc7n5YV1iG
	 Ly49uZrqJs+lxJvWPRnUlixS0oXDNUgHy73E62wItodWJ8IPxkW+7WmM5pfilkdDWg
	 6nJ7QUkl7zua32YuSXAetVJVNvkc3VK9brQucVV/fVmU0Todch2ED3n1/vgTuAnJ3b
	 KsmmYhvogEYm0BktHck35gKrm+lJ9oGoAsCe0F8xh6RJI/qdYx2w65zP2tSPJrP/df
	 4VDYoKSVJzmRsroMQR/rVQGlwANI22qRN7ynYQICCzjkQ4S0ylENpiiLLa7Hq3rATP
	 +r/NbArfGKGcw==
From: netdev-bot+sinfo@kernel.org
To: Zizhen Liu <pointerliu@126.com>
Cc: Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
 Xin Long <lucien.xin@gmail.com>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Simon Horman <horms@kernel.org>, MingXuan <omeux327@gmail.com>,
 linux-sctp@vger.kernel.org, netdev@vger.kernel.org
Subject: Re: [PATCH net] sctp: pass af->sockaddr_len to sctp_add_bind_addr()
 for stack addresses
Date: Wed, 23 Dec 2026 14:29:34 +0000
Message-ID: <179803617406.3287.10923824246069071641@kernel.org>
In-Reply-To: <20261223142343.974201-1-pointerliu@126.com>
References: <20261223142343.974201-1-pointerliu@126.com>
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
