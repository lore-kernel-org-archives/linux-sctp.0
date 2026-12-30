Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658591;
	b=HYj1Wf+KUVT1djNq72hZz2TdN0yBoMOhvOreB+rh26tlVU/6iPvvD1iqFngIoc3bWKJa
	 pHB4zqYydqzAi6xtSdFCi9CCfWiBjL8S71DaDB3LazCAGdu3UAW1KXgdB3qaU4ovJbJbT
	 Urkp9kToZtLbkBE/33nmXGQFf+KDk3gBFyEShWgXFUW8ztcxy07wxjdAdcK7IfzCYhVB/
	 9VovHrYfLE+xhRFR7YLLWnECqQM2vLZmqBqnYcRX9QKYEUTGMY9hgb0UA479Fqipof5zY
	 CP501Baogq0fpGFwA5bTYjpEnNcrPvpz5cMSnjxgFCDqufiPhcfHQfRpxOYieDgNt6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658591;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=soIYHQrU+/+VjaH/b6DOngPTHvHzyOoPZCdWTKAaXq0=;
	b=mvupoBGy/OzzxlGP0U7GizaRRsSlgMfE3n2oO/C67J5gjedAOUQ5CAXioRORODgVGOPL
	 VBWf93AUPdb86joCLbjMDwM8KSVXSp6KbPKbbzLsMDuIse8BtBGhw12XrpPa9PnqmqDNH
	 Nt5mxBTMUYGr97iandU4QT0vFje743eecBoGrgfc9Yao9bOqaJg8xuRp9ucir/+PMXJxv
	 Y0Tv4bIueACgFgM1FNkA/a9ELPftLdy/V3zvtP9KWevR0QrqVDIIPXiwUtaBD8TU7471v
	 WS8ZJU67wWD/DVtUQhbKMk7u3MFEf8A1n6Z30t88r4urRz8yHpLKQKwBPm6aizIMDCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIeVJxTQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC32E606A31F;
	Wed, 30 Dec 2026 19:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIeVJxTQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43F401F000DA;
	Wed, 30 Dec 2026 19:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798658591;
	bh=soIYHQrU+/+VjaH/b6DOngPTHvHzyOoPZCdWTKAaXq0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=HIeVJxTQyytSbFzZryz3N6Me7JVGN8jAsTewwRfq2HofvxABgtK9ZPSPaA4bUVz0H
	 Jwjmeov2FZ3WAW7jImIIuldIwzWTeGSnjFnLM76nb0FApwRwWPU901ns5FwCGpbe9P
	 patygJ9H5QXVdsrJMhALpUmbDJWDOXLju+YAP+MNeH2rzUV3Z5JguC/xXXiDwGY39/
	 ft1KYMJ1G4E66FGE3077r/xNzl+CCMZXbGUkoyRajOjLbMGcXEeweUsc8kCJfCb+rp
	 +U2PM6QoExzb7OY4pneIVgL7r6YzI0HJKRgZTkznuHRerWK3CrWNpweHyyHkFkuI7h
	 m6tFbI6dcJisQ==
Date: Wed, 30 Dec 2026 11:23:10 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Xin Long <lucien.xin@gmail.com>
Cc: Zhenwen Liang <zhenwenliang@google.com>, linux-sctp@vger.kernel.org,
 netdev@vger.kernel.org, Marcelo Ricardo Leitner
 <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de
 Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net] sctp: wake all asoc waiters when the association is
 freed
Message-ID: <20261230112310.5850cff1@kernel.org>
In-Reply-To: <20261230111954.1b6539d4@kernel.org>
References: <20261223012403.3843534-1-zhenwenliang@google.com>
	<20261230111954.1b6539d4@kernel.org>
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 30 Dec 2026 11:19:54 -0800 Jakub Kicinski wrote:
> On Wed, 23 Dec 2026 01:24:03 +0000 Zhenwen Liang wrote:
> > Senders blocked in sctp_wait_for_sndbuf() sleep exclusively on
> > asoc->wait. When the peer aborts, sctp_cmd_new_state() wakes only one of
> > them, and sctp_association_free() then removes the asoc from ep->asocs,
> > so the write space wakeups from sctp_wfree() no longer reach it. The
> > other senders sleep until a signal arrives.  
> 
> Hi Xin Long, is this one on your todo list?

blah, you just answered, sorry.
